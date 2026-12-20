Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B41606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 15:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DPWhgd1w;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CY1qx030
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=e9x3MYOZdiwlQgWHFaJK4fiC6Rug8ijDt26EJv8Xqsk=; b=DPWhgd1wyWwSmLbt5God7RN92C
	6Nsa2q8ygXJblnJeaLmuOdod/ril0ITMOcf6RRsMNXbVesglrAuXkTP/baLGW0PXl4SlHa6yc5nk7
	JecuyCmjpT2zYCWWBoJX+PRWdCBD0xgeHVINj7aKAOeahKBCSZtYRaPG7d8tdU5KGfaUQj4BBxv6r
	Yub74+4Y/pastn84cRz/6CNv+Q5P7ripfxtsMLPWUdfPYJbOXZCWXvIo17vcLfV7Ajtai68TYg9l5
	gOXQUyp7M/E64eC7GA0QYIbTt7sQfBZj5AlNg2O79g9pnhdnEj/KNsLhbySFgXdGM9B8iVRCpyIyy
	3cLwGhcg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ2E-00000006Tfo-2OAq;
	Sun, 20 Dec 2026 15:41:18 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJ2B-00000006TdK-0jx2
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 15:41:17 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-3869f03af6aso2559258eec.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 07:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781274; x=1798386074; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e9x3MYOZdiwlQgWHFaJK4fiC6Rug8ijDt26EJv8Xqsk=;
        b=CY1qx0305rjRgLZiTE1ogBpdNEEecA2sJ1RKYd1u9oyFBrYxajO3rTHUQKT/3TwNf7
         msrub0WHkXqYrwID+aQcKgC2zOBIaT5tZjffgz+3/strlPjh+UmQeeeXMpNuFLHHaEep
         aNJJmk3ggFInuD4yrr4F4mZNy+gu3yerfERlavVvgVDCvtltFrzwn0yArxvngL3P4Xdp
         hbQm0BYKbwlDAEhWbqPXWKRq8BixN2HuDcYtabEBSITkFDsPnkRDzNrMJRgcI26rlY7M
         edRsjNZ3yWPYAXxo82dwEYJ7UluH3rHXyY8/dkQwrC0q3jUhXe9mNuMoik2ep5TJSk1u
         +RYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781274; x=1798386074;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9x3MYOZdiwlQgWHFaJK4fiC6Rug8ijDt26EJv8Xqsk=;
        b=rosxXdYOrjLCs5xTGD9xHgMiErkTWZkMZUcHRObDTmLnyxkoMgfkKxL3gJwnmCedGL
         aEc9fbiSCTtpPqGUZ6FwDFjuPayRsEPB+JsbZNwgkvA6YxA2D41G76r9df2fcwA2/I3s
         4C9UDLidX8otoz+JvidDvDQzeQgmDIQ7hfc1JBQSBHlFGFKYvQpbXmn84EYdb16y45U2
         keh8RQrtZ4WQjIC3H6tJfNg7lDHvNyCT/eML8xx75DIsdYyCpvojdqfYHhHSvMo2wfFs
         k+DGQRdE2Lb9JVppwE7A2Gf6qxyTEo2gTQqCc4WxJ1JZ2a81oKMOG8gHy7UYhLzO+YLL
         STEQ==
X-Forwarded-Encrypted: i=1; AL+hErHlajj+XicDtKECDZArQscG1SvOAA2m7/7al5ComyKl85ERZp/6SA2Zf6vSudEKbgF11aQESwLpcSZ5Oom7i8sI@lists.infradead.org
X-Gm-Message-State: AB4q+uHXs8Tx8D49Vu/edNKizIqnkUk+xTVfZ4GLl2FU9SmAp0hQ3x2o
	btMFm5s29LW2zGXbnWKDqnNBEa4yO97rS/IuUdJjR4jtxmLzMI4K0R7Q
X-Gm-Gg: AZFdTZdzua1kvcWzlhW+XqgEbLR+WzsaxbWcEt0YGwxRXhARo0nTD0VMQy4yYXj9KP5
	ycI9uTqLFM3EfPmMuo/+DBBLoqXgQE2lr31k7uwOHufwdIFjTkrJBSFJ+pHwb+nm/ib7Qp8rbZC
	EPp69J7NBSmE57IniSZLltEIrsZh7rDCRSpCsjoIqE8Rthq3ceL53YdwPXJIMaZ5FdIjJ2+N7/1
	hnDegrvW8S6yySbZDQ+LQMSbK89AgxKti9vxY0UgmPwDkDPzwEd4D88+k29I71ayymqIUoKD7nb
	yndkEGnqP35Zr8gnisHRBLhyXyZarYq77yinE3CvBcq3C57JrThA04KS5KOnW//mA0BxNSCvQiI
	tTUbCQrfLQ/U+5GykhfjGejFU+OSX9l/H/mlOceWX0f2mJotVrOKsIUuwczQw9yQz/cp7oWINyr
	FdZsfTcMVpYbtPkV4EjJb62pr8NZp5b411DHrjEhzg6fCqzD4Dv9VLyp2VdrgyXo9+wco7ELnwP
	Bl5NBum7mb+r2ZJ7/bJwJF+YvUiTmpXwQep5keO0pVC/rUwl5Kp8FwXyKv0qbInVXVNAfBsTBj2
	Mit2aeajjTd7ZXJiHt+zp3fJL8tP8sLulGBWan0big04WBgJBpDz9uY3hFqLP1HCy+XyD16Cz0c
	V45Wr9LeXEZ6hMts3H4RZ
X-Received: by 2002:a05:7300:6c9f:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38a9a07c7bbmr8095879eec.4.1797781274115;
        Sun, 20 Dec 2026 07:41:14 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm16162993eec.11.2026.12.20.07.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:41:13 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/4] Add support for the Rockchip RV1106 and RV1103
Date: Sun, 20 Dec 2026 15:40:51 +0000
Message-ID: <20261220154055.2545623-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_074115_215451_810EDD9C 
X-CRM114-Status: GOOD (  16.44  )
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

This series adds the devicetree support for the Rockchip RV1106, a
Cortex-A7 SoC aimed at IP cameras, its RV1103 package variant, and the
Luckfox Pico Mini B, a small RV1103 board. It carries on Simon Glass's
series, with his authorship.

Changes in v5, rebased on v7.4-rc7:
- Patch 1: drop Vladislav's Tested-by, which was not given for this
  patch (Krzysztof)
- Patch 2: map 0x200 bytes for the SARADC, as the vendor dtsi does:
  its registers reach 0x127 (Sashiko)
- Patch 4: end the ubi partition at 0x7f00000, 1 MiB before the end
  of the flash. Rockchip's USB loader reaches only the first 261120
  sectors (0x7f80000), so a reflash through it never rewrote the last
  blocks, and UBI refused the stale headers left there (Angelo [2]).
  Through the same loader a Luckfox Pico Plus also reports 261120
  sectors, and reads past them return 0xff (writes not tried)
- Angelo's Tested-by, both given on v4 with v7.4-rc6 and his U-Boot
  RFC: on patch 2 [3] (a Mini B from its SPI NAND with the root on
  UBIFS, and the same board as a Pico Mini A from a microSD card with
  ext4; the Mini B leaves the SARADC disabled), and on patch 4 [2]
  with this partition layout, passed as mtdparts on the kernel
  command line, over several reflashes

Tested here, on v7.4-rc6: patch 2's SARADC node on a Luckfox Pico
Ultra W (RV1106G3; its board dts is not in this series). The driver
probes with the 0x200 mapping, both channels read (channel 0 at 1023
with the board's key released), and adc-keys registers on it. Nothing
else changed in content since v4, whose tests on the Mini B [1] stand.
dt_binding_check (grf, arm/rockchip) and dtbs_check with W=1 are
clean on v7.4-rc7.

I used an AI coding assistant (Claude) for the review follow-up, the
checks and these mails; I reviewed the result. The Ultra W test is
mine, the partition test Angelo's.

Angelo's Pico Mini A binding and dts [4] go on top of this series.

[1] https://lore.kernel.org/r/20261208165948.1280063-1-weihong.guan@gmail.com
[2] https://lore.kernel.org/r/20261210130742.2028484-2-angelo.compagnucci@gmail.com
[3] https://lore.kernel.org/r/20261210130742.2028484-1-angelo.compagnucci@gmail.com
[4] https://lore.kernel.org/r/20261210130821.2029783-1-angelo.compagnucci@gmail.com

Simon Glass (4):
  dt-bindings: soc: rockchip: grf: Add RV1106 compatibles
  ARM: dts: rockchip: Add support for RV1106 and RV1103
  dt-bindings: arm: rockchip: Add Luckfox Pico Mini B
  ARM: dts: rockchip: Add Luckfox Pico Mini B

 .../devicetree/bindings/arm/rockchip.yaml     |    5 +
 .../devicetree/bindings/soc/rockchip/grf.yaml |    6 +
 arch/arm/boot/dts/rockchip/Makefile           |    1 +
 .../rockchip/rv1103-luckfox-pico-mini-b.dts   |   89 ++
 arch/arm/boot/dts/rockchip/rv1103.dtsi        |   16 +
 .../arm/boot/dts/rockchip/rv1106-pinctrl.dtsi | 1398 +++++++++++++++++
 arch/arm/boot/dts/rockchip/rv1106.dtsi        |  339 ++++
 7 files changed, 1854 insertions(+)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rv1106-pinctrl.dtsi
 create mode 100644 arch/arm/boot/dts/rockchip/rv1106.dtsi


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1


