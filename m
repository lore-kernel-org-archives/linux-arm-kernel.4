Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199FF606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 18:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4sTpq2lG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TMskYqUm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iIylibi0B/n5IFi5SjgUavOE5S6axjJabzVgOSeL8k0=; b=4sTpq2lGuFrtSRo8WP+L6hoIJE
	5KLueESQlGrWhDs/D86BnX1iZ9uHsTbcUAtsnM4AJ7GtyqvUpXgTL2CGjWfp0VwmIRhde5Dw3o5wK
	QptX366HJHcVEA058Tgv0cuq70Wyh0fuxCNl3JzERq9SIT8XnMXJq2I/cgLtL090P3rA2UVUaI6zO
	aS2bVUW+ZIqzjEDnOs/TkDJwYx6AZQz3EvsIPNZ/LAnOFEKVvB4+sN0zm4TdE36DhnRqxVi6SQYkb
	+0Czh3zvwIn6KXUuu3mXb0zS2NshttiDZSQRXXo8j4i4xQNLuTXbXnex8dg/zE8/z0hFRx2QKKJJ5
	AR15hg5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbikL-0000000GHc6-2rhV;
	Thu, 10 Dec 2026 18:20:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbikK-0000000GHbo-2QNb
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 18:20:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4391843073;
	Thu, 10 Dec 2026 18:20:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53A5E1F0092B;
	Thu, 10 Dec 2026 18:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926800;
	bh=iIylibi0B/n5IFi5SjgUavOE5S6axjJabzVgOSeL8k0=;
	h=Date:From:To:Cc:Subject;
	b=TMskYqUmnifrNHk5Dg0hOVu1VefKM4lQFmcVZvjkIydYKeMWohEVng//0gS68+qJj
	 vROt8jkbDuhGC1KyuCdU/VVxDNzlFQ2kXkqw+dD5BCTuae4NRYipBscqYHGHA90NB3
	 QSPFn28Uf4JGLkjKqypo7tKgphm64F7LWfqsLn5S5y5RMQaiQm4thKO0GWdxIC/vOJ
	 OcrGvJBjnUvLXdrqexwaZm+1osEumsq7d47eXMJExIyI1UyUryH522UTEULdXLbtms
	 LxbjZ+qCQJOefp/WQRs0orGpKtUhV/S/BxhEmhNX8BjfNRGuXYkTLAhV7+OgpA3GDq
	 aPIvrzj5eAQkA==
Date: Fri, 11 Dec 2026 02:19:55 +0800
From: Chen-Yu Tsai <wens@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>, linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org
Subject: [GIT PULL] Allwinner clk changes for 7.5
Message-ID: <axrtS-g701UJumBb@home.wens.tw>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="c8awdPubEktpyf+r"
Content-Disposition: inline
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--c8awdPubEktpyf+r
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/sunxi/linux.git tags/sunxi-clk-for-7.5

for you to fetch changes up to b5bf2acdefc53631921a0877243bc2c9bf18143e:

  clk: sunxi-ng: a523: export the main CCU OF module alias (2026-12-03 21:37:29 +0800)

----------------------------------------------------------------
Allwinner Clock Changes for 7.5

The main addition this cycle is support for the Allwinner A733 main CCU
and PRCM (R-CCU) clock and reset controllers, along with dual-pattern
SDM support in the sunxi-ng library. The A733 DT bindings and header
IDs are shared with the A733 DTS changes, if we do end up landing them
this cycle.

For Display Engine 3.3, the clock and reset definitions were fixed, and
the plane-mapping registers are now exported via a regmap for the DRM
driver rather than being preset by the clock driver.

Several bugs across existing drivers and helpers were also fixed:
- Avoid 32-bit overflow in N-K-M rate calculations on 32-bit ARM
- A31: fix LCD CH0 and IEP clock mux bit widths
- R40: select REGMAP_MMIO in Kconfig
- H6: allow the S/PDIF clock to set the audio PLL rate, and keep both
  parents enabled while switching the VP9 clock
- H616: gate PLLs via their output enable bit instead of powering them
  down, register CPU and GPU PLL notifiers before their mux notifiers,
  fix the EMAC 25 MHz clock parent/divider, and allow S/PDIF to set the
  audio PLL rate
- A523: export OF module aliases for the main and MCU CCU drivers

----------------------------------------------------------------
Arun Iyengar (4):
      clk: sunxi-ng: h616: Fix the EMAC 25 MHz clock parent and divider
      clk: sunxi-ng: h616: Let the S/PDIF clock set the audio PLL rate
      clk: sunxi-ng: h616: Gate the PLLs with their output enable bit
      clk: sunxi-ng: h616: Register GPU PLL notifier before mux notifier

Chen-Yu Tsai (1):
      Merge branch 'sunxi/shared-dt-ids-for-7.5' into sunxi/clk-for-7.5

Herman verschooten (1):
      clk: sunxi-ng: sun6i-a31: Fix LCD CH0 and IEP clock mux widths

Ilya Titov (1):
      clk: sunxi-ng: h616: register CPU PLL notifier before mux notifier

Jernej Skrabec (4):
      clk: sunxi-ng: h6: Let the SPDIF clock set the audio PLL rate
      clk: sunxi-ng: h6: Keep both parents running while switching VP9 clock
      clk: sunxi-ng: de2: Fix Display Engine 3.3 definitions
      clk: sunxi-ng: de2: Export register regmap for DE33

Junhui Liu (8):
      dt-bindings: clk: sun60i-a733-ccu: Add Allwinner A733 support
      clk: sunxi-ng: sdm: Add dual patterns support
      clk: sunxi-ng: a733: Add PRCM CCU
      clk: sunxi-ng: a733: Add PLL clocks support
      clk: sunxi-ng: a733: Add bus clocks support
      clk: sunxi-ng: a733: Add mod clocks support
      clk: sunxi-ng: a733: Add bus clock gates
      clk: sunxi-ng: a733: Add reset lines

Pengpeng Hou (3):
      clk: sunxi-ng: r40: select REGMAP_MMIO
      clk: sunxi-ng: a523: export the MCU CCU OF module alias
      clk: sunxi-ng: a523: export the main CCU OF module alias

Romain TISSERAND (1):
      clk: sunxi-ng: nkm: avoid 32-bit overflow in rate calculations

 .../bindings/clock/allwinner,sun60i-a733-ccu.yaml  |  107 +
 drivers/clk/sunxi-ng/Kconfig                       |   12 +
 drivers/clk/sunxi-ng/Makefile                      |    4 +
 drivers/clk/sunxi-ng/ccu-sun50i-h6.c               |    9 +-
 drivers/clk/sunxi-ng/ccu-sun50i-h616.c             |   59 +-
 drivers/clk/sunxi-ng/ccu-sun55i-a523-mcu.c         |    1 +
 drivers/clk/sunxi-ng/ccu-sun55i-a523.c             |    1 +
 drivers/clk/sunxi-ng/ccu-sun60i-a733-r.c           |  277 +++
 drivers/clk/sunxi-ng/ccu-sun60i-a733.c             | 2402 ++++++++++++++++++++
 drivers/clk/sunxi-ng/ccu-sun6i-a31.c               |   12 +-
 drivers/clk/sunxi-ng/ccu-sun8i-de2.c               |   82 +-
 drivers/clk/sunxi-ng/ccu_nkm.c                     |   30 +-
 drivers/clk/sunxi-ng/ccu_sdm.c                     |   52 +-
 drivers/clk/sunxi-ng/ccu_sdm.h                     |   29 +-
 .../dt-bindings/clock/allwinner,sun60i-a733-ccu.h  |  291 +++
 .../clock/allwinner,sun60i-a733-r-ccu.h            |   38 +
 .../dt-bindings/reset/allwinner,sun60i-a733-ccu.h  |  129 ++
 .../reset/allwinner,sun60i-a733-r-ccu.h            |   23 +
 18 files changed, 3492 insertions(+), 66 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/clock/allwinner,sun60i-a733-ccu.yaml
 create mode 100644 drivers/clk/sunxi-ng/ccu-sun60i-a733-r.c
 create mode 100644 drivers/clk/sunxi-ng/ccu-sun60i-a733.c
 create mode 100644 include/dt-bindings/clock/allwinner,sun60i-a733-ccu.h
 create mode 100644 include/dt-bindings/clock/allwinner,sun60i-a733-r-ccu.h
 create mode 100644 include/dt-bindings/reset/allwinner,sun60i-a733-ccu.h
 create mode 100644 include/dt-bindings/reset/allwinner,sun60i-a733-r-ccu.h

--c8awdPubEktpyf+r
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEE2nN1m/hhnkhOWjtHOJpUIZwPJDAFAmsa7UkACgkQOJpUIZwP
JDAnrw//RoW+Vc2rHgjx+cS+SbxN6GGrq7gHuuOHHbxACAYA5J+3Mxa4uWb1FEY+
necCCrRPMiPEBzeqPEufRDdbBw3AbM2fjpxq9AeVkb05eS2rMYcOwyy1fuBefy69
LoLrcH7RWjDGqH+cfbqHZCp9PNl4RyA5Hf+mkd/sNebGTf8Ly6gwnZaTh9DmH1j3
KsIBHvwR/j6JJ4GwbqnA8/PfMzb/DEF11je2+lY++oZQwGnmJRV0Bd1MmVUwx/Ap
VP9QZ8LphTSFYcwC7n0a1483LXYnKNZ3i5zr5KeO89C4K7Cu6wPbGhZouGaYqE8h
0x4+pLJl9KJP6mz6mDeA//zmSNLEvrba7LIP6rs9Uq93EtGtr3FMI95yU6DVuEzz
+4k2JdFLRytw8pTB4s3SdL+v45aFpHZw0sdNrPkYwPRxSwELfkw8L7azYuIwDjKy
Y/2ApZqXXvi88pg0/51FS0+dXSEOnYL5/ciOsiHjp9qSksw/qeUSGogGCgSTdgR3
qxI7klhr6y7TVPjQRgeb3BdDujKXH/iIYksEwekICqOvnNpHhTbkZRWnxkDCRDB+
c0Zh1YYGZBz4V2DfuILV+85OabfjRXLSxu/MdWs/ltwtCV0gsvf2siee83nELm6n
JYFWVQPOwFX7VNHh/7G/XlsmKWmCNMmaELfhLALSIdMNrBoIOMA=
=G5Vt
-----END PGP SIGNATURE-----

--c8awdPubEktpyf+r--

