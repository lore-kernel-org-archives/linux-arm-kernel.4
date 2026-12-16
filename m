Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2311606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mHq9ncCS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocF0IgZ7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hc44RRxs574/nY14YTwEt7/L+woJ9rfYKH5/krNKSXo=; b=mHq9ncCSY7uUbOzpsYtmLIkasx
	XuNFD2Sp7IPl9XjAs1a6RmmRu03d+8gOlBzRgGBZxYiFRkIf/8CGlpzS05fApTJmlunATqEH0IRia
	+MnPh/tPiplw0Seml1wTR2nGU0IMLPtJGLJlAodM64jUHiinLOoRWlR+XgvhApynMztivuBG/xzUf
	EoLXblm1rnn1fRd//5X+z+2zRKgwiWOOIvke/2jTcwpjmJYy/beKOXq1epawb3QQJQ7eILL/2AnSS
	SYwroHxtPmZGFDI+yVV2lzwWP32ftLx3wO7fu8G5AdVa0R6HenIohMe92jfCeH0/6kqBOgG5RgRgN
	URMOzVYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWX-0000000DwqA-0iy6;
	Wed, 16 Dec 2026 13:58:29 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpWT-0000000DwnX-2esT
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 13:58:27 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-38a4e434818so51096eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 05:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429505; x=1798034305; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hc44RRxs574/nY14YTwEt7/L+woJ9rfYKH5/krNKSXo=;
        b=ocF0IgZ7gnu8hHm0mT1c87jDqMA2BGwf/fXAjGH1SWA5YWUuqUeQux/+hWzI+E/54A
         VSoDW7tYhfrm8KBPPIfja0JwX+vJzQQBiop6wSeV9Jl05h1ZniySBXZvHFQ6VQoo1Hf2
         f8YaDuJ2GGjVBu/w+JbXCt0HmrPe6ymsJWsM10uuIVq4KFPX8nS+LrlHagcVpa2ITQIF
         INa6U+7eJgP/ibUhrxiIULk3H6e9dOXZXp7fbMDSxYa9PgJJDh3X1dr3czxZlb0UH/BV
         3j5dyIiZwmVV/x8B8YTf5UHq3VylRcLqtJtGZ16Ry5iDmMt0DZ9vSt+XmyIDgdb7O2oz
         TsFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429505; x=1798034305;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hc44RRxs574/nY14YTwEt7/L+woJ9rfYKH5/krNKSXo=;
        b=DhD5s/GYy0dxWSbHpnvTn1PYAn0asUlx3mWWizj7A+qwi7K0TfkUkE9UfBi1WbAyOD
         XGXaCnt8/Sx46wjGdarucjXTkVJaUSZt+A95qw7LdezHNm+sxzsYCERRVthj1NPaKduc
         eyOJ3iKNo/HVPtMAkYQ2RL4W5upWl/kQxUKwtgX7PhrH6Yle2C7g17rLRMkheWAXmiWZ
         7hRSugu39HJIE69vDFaXbU8v1O3opWiNPAjMvPnmYtpsy9lQGHNb/mJwOOfn/boWTo3V
         iWnY5Ps+3D196AOcZ9bNFdLp4G1CLsUrBjiod7sJ/pxSvG0C3l5VzJH0Zg31QR2CMij6
         9XnA==
X-Forwarded-Encrypted: i=1; AL+hErH7R+lbJEhRkOtOqbnjJSAnPxvVFwzkU9bjCZaIVdjwvMGkfaJfnhnL7EDKhzh8Z+xJwT8+l+p8WCjca0wZoejv@lists.infradead.org
X-Gm-Message-State: AB4q+uGAbE5li4kNZioC2qv6pijosfjeWPk14irl+zH9lv4MZ0d17MWH
	EEzAch2hmhQKSQ/oY4Z9AucFfS/9r1H15K3TfMxBWv2wPpe1ZvaNrlyXjd4Wcz8K
X-Gm-Gg: AZFdTZdMuemP3a4YOF0nxFbBNoEqtBDKd7adYTOFakNE001MYhFeY6jfI15dGl9sh3T
	ezEL4E2CUNt1cjgBKlXFozrgliIg+zw63yImx0CwgLedmkfZfdpOCMhwXKTHxN+PPQyjblr/Oz0
	bUJa5iKze0aPkntQGgmnftOise+UwUiuXnowLFFJrIAw6HjOOOwPewXhNUwM3EordJ1gUh1PUA0
	ih32IN4lhq0FshyWJrYQ6vqogfN0/ZF5BfahsSeNE0isbNvDbhUvoIBo0gQtSh0lyuxb4gAWDys
	sXBGRHrtEl1NX1ZhvmP7CK7vb8pRoGpkHNnMmF6oiYgUCKqjJDGxHMH3Ix68WmFnOX/zGGJzJnk
	tGl4YRFqQKfyQIE5kPiju5W78fq7w4ERQEIenLa/3nqu76PCe3VDaDPsFvsc+gzXaEZiuBjn8Kc
	2+zB0pkIlSQVwhtd4CsTkqfjgcC3ccJXQKgJc6HdH6/wRhfsK1exGcJyFM186J2gMvT3pydXk3w
	qphQE2krj/dIbrwqhts6F4/OHPuz/6pJnhKYNCWW7wf6MVwG/0yS8lJYMY5+w5GRmoD1wDgd/Qb
	Hmc9nApKmOi+W3iSd/88h8r0k18hr5n8nSg8VkUGcW4QeFc0KxARSCURoXYz2/EJVNRqJ28sI/t
	ZFNHx/FUZVv4RebQij6wO
X-Received: by 2002:a05:693c:2298:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-38a6578d116mr134459eec.3.1797429504483;
        Wed, 16 Dec 2026 05:58:24 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm12212946eec.11.2026.12.16.05.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:23 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Hugo Osvaldo Barrera <hugo@whynothugo.nl>,
	Zhang Yinkui <yinkui.zhang@nanocode.cn>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Weihong Guan <weihong.guan@gmail.com>
Subject: [PATCH 0/4] Add the YourLand CodeBook
Date: Wed, 16 Dec 2026 13:57:53 +0000
Message-ID: <20261216135757.2179563-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055825_722460_0AC21448 
X-CRM114-Status: GOOD (  12.68  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The YourLand CodeBook is a 14-inch RK3588 laptop. This series adds the
YourLand vendor prefix, the board's binding, a compatible for the
Bluetooth part of its BCM43752 (AP6275S module) and the board's
devicetree. GEDU Tech, the company behind YourLand, agreed to the prefix
and to the board going upstream; Zhang Yinkui of GEDU Tech is on Cc.

The BCM43752 compatible takes over Hugo Osvaldo Barrera's posting from
June, which wasn't followed up: per Conor's review there, a binding
entry with a fallback compatible and no driver change. Hugo is on Cc.

Tested on the machine with a 7.4-rc6 based kernel, booted with this
devicetree built on for-next: the eDP panel and backlight, HDMI0 (a
monitor's EDID and ELD, page flips, audio), NVMe, eMMC, SPI NOR, Wi-Fi
and Bluetooth (on the fallback compatible), the keyboard, touchpad and
both USB-A ports (USB storage), the USB camera, the GPU (panthor; Mesa
Panfrost GLES 3.1 and PanVK), the NPU (Rocket, Teflon), video decoding
(a conformance vector each for H.264 on Hantro and HEVC on rkvdec), CPU
DVFS, audio playback and recording, the RTC, the lid switch and the
charge LEDs.

Besides the usual Rockchip options, the board needs
CONFIG_DRM_DISPLAY_CONNECTOR (HDMI0's 5 V supply),
CONFIG_SND_SOC_SIMPLE_AMPLIFIER and CONFIG_SND_SOC_ES8326; arm64
defconfig has the first two as modules, not the codec.

Left for a later series: the SC8886 battery charger (waiting for its
binding), the CW2017 fuel gauge, the USB-C PD controller and suspend.

The devicetree was written with the help of an AI coding assistant
(Claude); I reviewed every line and ran the tests above on the hardware.

Weihong Guan (4):
  dt-bindings: vendor-prefixes: Add YourLand
  dt-bindings: arm: rockchip: Add YourLand CodeBook
  Bluetooth: dt-bindings: net: bluetooth: Add BCM43752
  arm64: dts: rockchip: Add YourLand CodeBook

 .../devicetree/bindings/arm/rockchip.yaml     |    5 +
 .../net/bluetooth/brcm,bluetooth.yaml         |    1 +
 .../devicetree/bindings/vendor-prefixes.yaml  |    2 +
 arch/arm64/boot/dts/rockchip/Makefile         |    1 +
 .../dts/rockchip/rk3588-yourland-codebook.dts | 1394 +++++++++++++++++
 5 files changed, 1403 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3588-yourland-codebook.dts


base-commit: b26739a0015c6bf48c488be6965c86b4ae0e95b9
-- 
2.47.3


