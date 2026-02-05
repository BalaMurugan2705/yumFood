
import UIKit

class OnboardingContainerViewController: UIViewController {

    private var pageVC: UIPageViewController!
    private var pages: [OnboardingPageViewController] = []
    private var currentIndex = 0

    @IBOutlet weak var pageControl: UIPageControl!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupPages()
        setupPageViewController()

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleAction(_:)),
            name: .onboardingActionTapped,
            object: nil
        )
    }

    private func setupPages() {
        let storyboard = UIStoryboard(name: "Onboarding", bundle: nil)

        func makePage(
            bg: String,
            icon: String,
            title: String,
            desc: String,
            button: String
        ) -> OnboardingPageViewController {
            let vc = storyboard.instantiateViewController(
                withIdentifier: "OnboardingPageVC"
            ) as! OnboardingPageViewController

            vc.imageName = bg
            vc.iconName = icon
            vc.titleText = title
            vc.descriptionText = desc
            vc.buttonTitle = button
            return vc
        }

        pages = [
            makePage(bg: "bg1", icon: "TransferDocumentIcon",
                     title: "Order For Food",
                     desc: "Lorem ipsum dolor sit amet...",
                     button: "Next"),

            makePage(bg: "bg2", icon: "DeliverBoyIcon",
                     title: "Easy Payment",
                     desc: "Lorem ipsum dolor sit amet...",
                     button: "Next"),

            makePage(bg: "bg3", icon: "CardIcon",
                     title: "Fast Delivery",
                     desc: "Lorem ipsum dolor sit amet...",
                     button: "Get Started")
        ]
    }

    private func setupPageViewController() {
        pageVC = UIPageViewController(
            transitionStyle: .scroll,
            navigationOrientation: .horizontal
        )

        pageVC.dataSource = self
        pageVC.delegate = self

        pageVC.setViewControllers(
            [pages[0]],
            direction: .forward,
            animated: false
        )

        addChild(pageVC)
        view.addSubview(pageVC.view)
        pageVC.view.frame = CGRect(
            x: 0,
            y: 0,
            width: view.bounds.width,
            height: view.bounds.height - 80
        )
        pageVC.didMove(toParent: self)

        view.bringSubviewToFront(pageControl)
    }

    // MARK: - Button Action
    @objc private func handleAction(_ notification: Notification) {
        guard let title = notification.object as? String else { return }

        if title == "Get Started" {
            openLogin()
        } else {
            goNext()
        }
    }

    private func goNext() {
        guard currentIndex < pages.count - 1 else { return }
        currentIndex += 1

        pageVC.setViewControllers(
            [pages[currentIndex]],
            direction: .forward,
            animated: true
        )
        pageControl.currentPage = currentIndex
    }

    private func openLogin() {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let loginVC = storyboard.instantiateViewController(
            withIdentifier: "OnboardingViewController"
        )

        loginVC.modalPresentationStyle = .fullScreen
        present(loginVC, animated: true)
    }
}
extension OnboardingContainerViewController: UIPageViewControllerDataSource {

    func pageViewController(
        _ pageViewController: UIPageViewController,
        viewControllerBefore viewController: UIViewController
    ) -> UIViewController? {

        guard let index = pages.firstIndex(where: { $0 === viewController }),
              index > 0 else { return nil }
        return pages[index - 1]
    }

    func pageViewController(
        _ pageViewController: UIPageViewController,
        viewControllerAfter viewController: UIViewController
    ) -> UIViewController? {

        guard let index = pages.firstIndex(where: { $0 === viewController }),
              index < pages.count - 1 else { return nil }
        return pages[index + 1]
    }
}

extension OnboardingContainerViewController: UIPageViewControllerDelegate {
    func pageViewController(
        _ pageViewController: UIPageViewController,
        didFinishAnimating finished: Bool,
        previousViewControllers: [UIViewController],
        transitionCompleted completed: Bool
    ) {
        guard completed,
              let currentVC = pageViewController.viewControllers?.first,
              let index = pages.firstIndex(where: { $0 === currentVC }) else { return }

        currentIndex = index
        pageControl.currentPage = index
    }
}
extension Notification.Name {
    static let onboardingActionTapped = Notification.Name("onboardingActionTapped")
}
