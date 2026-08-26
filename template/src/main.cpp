#include <print>
#include <string>
#include <vector>

struct Point {
    int x;
    int y;
    std::string name;
};

static Point make_point(int x, int y, std::string name) {
    return Point{x, y, std::move(name)};
}

int main() {
    std::vector<Point> points;
    points.push_back(make_point(3, 4, "origin-ish"));
    points.push_back(make_point(-1, 7, "elsewhere"));

    for (auto const &p : points) {
        std::println("{}: ({}, {})", p.name, p.x, p.y);
    }
    return 0;
}
