# Shopping Funnel and A/B Test Analysis

**Dashboard:** https://public.tableau.com/app/profile/ajay.gurjar6608/viz/ShoppingFunnelandABTestAnalysis/Dashboard1

## Funnel (Google Analytics 4 public sample, BigQuery)
| Step | Users | Continued from previous step |
|---|---|---|
| Visited | 267,116 | |
| Viewed product | 59,878 | 22.4% |
| Added to cart | 12,298 | 20.5% |
| Checkout | 4,644 | 37.8% |
| Purchased | 2,603 | 56.1% |

- Overall, 0.97% of visitors completed the funnel.
- The lowest step conversion is product view to cart.
- View-to-cart rate is similar across devices and major countries.
- Paid ads (17.0%) trail referral (22.6%). Unclear source groups are excluded.

## Proposed next steps (not yet tested)
1. Review paid ad targeting and landing pages.
2. Test a clearer add-to-cart area on product pages. Main metric: view-to-cart rate.

## A/B test (separate Cookie Cats mobile game dataset)
This demonstrates the method and does not test the proposals above.

| Retention | Gate 30 | Gate 40 | p-value |
|---|---|---|---|
| 1 day | 44.82% | 44.23% | 0.074 |
| 7 days | 19.02% | 18.20% | 0.0016 |

Recommendation: keep the gate at level 30. Caution: group sizes (44,700 and 45,489) suggest a sample ratio mismatch, so assignment should be checked.

## Limitations
The funnel uses each user's first time at each step. Device, source and country are one value per user. Differences between groups are not proof of cause.
