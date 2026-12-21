Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7683606A684
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1Gp2u+LI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aRPDTVF0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PGJrcJGHwQ2+FC7Tms47p3poWZ8Ltwi78sqk7gQRrgw=; b=1Gp2u+LIO6D2ogK5QRnc8iujgG
	CmZYMXy11rUrRs+TwIdJOcWjt+28s8ZotesCwaHZXHTrL4w3N5geUXpZVws5AIM+O9nwykMU8T6nq
	Fse1HhvnIxUYdOj+8BnqbbJ0zgehKaFJC9RFRpInnqEb3HEOkUV/MfFE0Rxgy8BV0+NlvjM7+fBY8
	2XuUECB+YucFfMlVV8BJLVvvtIVu321CsWTh2owwV+yWPwYNmDlKPRycEPFhViMpXsxhUQ++IqZ9Z
	E9Eif94x7uN7wyk1q5C1LkDIE3W6atJ9K/uXcEK4gv2EXDVoM7mVwIZYLuiGhds3N6HbRqfdY6xmZ
	yAaADe7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUu-00000007YoM-2Zk0;
	Mon, 21 Dec 2026 09:16:00 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUc-00000007Ycb-0BdW
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:55 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4efb90d8790so517093f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 01:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844540; x=1798449340; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PGJrcJGHwQ2+FC7Tms47p3poWZ8Ltwi78sqk7gQRrgw=;
        b=aRPDTVF0SBaqIIAYE+Ih9+Bsiy/ZXYYbjwBXsMEXxZgL5UdszxKeh5AYn3cAOane6V
         8JMMoaKJ23uF581d5zLLyTF6H7JlS7T6vjv8ll0cctef5YONiqFSP9VuIMiNYUa3mcdx
         cNCwi08eqX51117aC2y73qZK+kER7ubb7EIBbynH58OOJ/WiPNwLsFq0zA/8o+H1V3TQ
         iH03CcmHh3wbR55pD6+67sGi/nXMjQ4jl3m/w/itUvqu6OaUzhe9ImkTQnppwIBb4L2J
         37adhAHz0ZfgfxUEfeWTNQ9H9p4kErbF+n7V7qS2gdrA6xJ8noyQ4g1cnVMtXvX4etXm
         XUnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844540; x=1798449340;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PGJrcJGHwQ2+FC7Tms47p3poWZ8Ltwi78sqk7gQRrgw=;
        b=XQUogYU6zH6++LLWvtJHAWRgFppbdw3uZIHWUJ1UAGFsim8ua8QwRoXB4pwCR9JbQA
         cym1yuEsM9Vcj0wUar1093PkW2TlFxNj7nv3GuSCj/mMrvnfwMLcUb8uhDMprTKGJ+9X
         ygpb9Ipv5xOm5UhfoyEev22Ya0hMEdXLqDz/uZbOenfDQfY4j5LMcHr9qoXH+HXvRg0i
         78etyr3Sd9yjSmQmRA48G10TkS8CxG1zuvNRpvyynTKXBruZMkGwgZqa9cvmfF2ehAvA
         ML7X7QmG+L+8Uw6Hqvsoxxig0yImbG0uGJY5gdMJ4W1U9WpKgj0Tnreg5V1JlqGJ6TpI
         8IEg==
X-Forwarded-Encrypted: i=1; AL+hErEqB0h1D/XZ79Mi+O1taj0yp0b5eAKsXnGcrpFviiq3MyDnFyHOQhuRRiYEzCUSYfy6WVtbYnFwxL9WmhWYoJ4H@lists.infradead.org
X-Gm-Message-State: AB4q+uGSuvQgFFMBebkywDbByN804yElxVCRbavPiTQ9+YccOMhemBSB
	+GOaykUUGpxVOUkP3ACXT0INleE1KevNKQYwSjsyK40mfsN/JnV0Lc28
X-Gm-Gg: AZFdTZdXujEntpXDdY1cp46qiuNgLP5iJUls4bdyS8s82RLUjxzePQnvYjnD3pYBIjw
	w7CNYACvYg2zWvSlp/DuyLv9s1r4yHr4++0bza1jSId7SBXMED4TA12V9Ee8EThpmj/7eisL9aH
	zRPOXnonwjMF7PELqDOBSzwUncZn94MPujjaxQ9PQMK56xJ6ToUP9c2CRcJXzsX/ro6IHIoYQU5
	4cVHUWHq7HAmO8DtYnUBfWgr4Or4crkqc2CbUbdJJiV6NzaI9Kij3QekJ5MDvRVSv/Mo+bnU9bT
	YG/m/Uq3yU+FiOLa0TNit5sMkmOEhqeUpg1SaCh8+tSO0V1O6z9TUkgRjIeV99HxOBdf7pVg9kl
	t2KW+c6aIXtNvhJ2m1WAc62KKkB7dSaPO31FhvNvbig61UcbznY08luZmk7ooV7JQ7fgpcZjdKR
	mqkLGqz+dDdnufx0g/lEYqefUcc1aRXJv3tJTTF5xmr4kkNCT9QlmdzqbR6LijVKll+MC/DMMZL
	G4hr8lFmYZ54d+eijjreRWYpaQwx2IuO8QQ1KXAcrbiHInLXuuVZbIJ20/IUfscYAGL6qRZH5+V
	tmM315u/EZPp6eXkytwAhUIxdQckKjG/1JatC4RJJg4FSmKy9XWGp2FiBbfnCLB1a3W/YHLQbAP
	JMkR6CZikuuUL/zHavb9emwEIjg/zsnwP0igwF82ZTQ==
X-Received: by 2002:a05:600c:800c:b0:4bd:a0a3:4dac with SMTP id 5b1f17b1804b1-4bdb2569bb7mr100553235e9.21.1797844539288;
        Mon, 21 Dec 2026 01:15:39 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:38 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 00/09] RK3568 NPU support for the rocket accelerator (driver series)
Date: Mon, 21 Dec 2026 10:15:29 +0100
Message-Id: <20261221091538.17135-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_011545_316300_2C8690D4 
X-CRM114-Status: GOOD (  12.59  )
X-Spam-Score: -1.9 (-)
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

v10 of the RK3568 NPU support for the mainline rocket accelerator.
This is a NEW thread on purpose: v9 was (incorrectly) threaded under
v8, which burying the series in unrelated mailboxes (Krzysztof
Kozlowski's review of v9).  Please use b4 or a fresh thread when
replying.

Following the v9 review, this series contains ONLY driver code
(drivers/accel/rocket + drivers/iommu); drivers do not depend on DTS.
The dt-bindings and DTS changes of v9 (v9 01-04) are split into a
separate DT series ("[PATCH v10 00/05] RK3568 NPU device tree
support", sent to devicetree@ / linux-rockchip), which this series
does not depend on: the driver matches rockchip,rk3568-rknn-core from
its own OF match table and simply does not probe until the DT nodes
land.

Other v9 review items addressed here:

- checkpatch: the whole series was run through scripts/checkpatch.pl
  and scripts/checkpatch.pl --strict; all reported warnings are fixed
  (the "DT binding docs and includes should be a separate patch"
  warning went away with the DT split; a "fall through" comment in
  05/09 was reworded).  The remaining "Unknown commit id" notes on
  Fixes: tags refer to commits not in every tree and are ignorable.
- No functional changes vs v9: the patches are byte-identical to
  v9 05-13 except for the commit-message rewording in 05/09.

Same base as v9 (v7.4; the series also applies cleanly on v7.4 final,
released 2026-12-20).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with v9 (identical code):

- stock 200 MHz / 825 mV: conv2d-cal int8 maxdiff=1 (computes),
  MobileNetV1 int8 top1 match (class 550), maxdiff=1, exact=99.2%;
  20x open/close of /dev/accel/accel0 after submits: 0 WARNING/BUG.
- local 900 MHz / 1.0 V DT (overclock is downstream-only, NOT part of
  this series): identical correctness, pure inference 5.6 ms (3.1x),
  0 WARNING/BUG, ~46 C.
- No BUS_ERROR, no job timeouts in either configuration.

Weihong Guan tested the driver patches (v9 05-12) on an RK3588
(YourLand CodeBook): patch "Keep the IOMMU domain attached across
jobs" (05/09 here) saves ~25 us/job of submit-to-done overhead
(0.82 -> 0.09 ms; MobileNetV1 13.5 -> 12.7 ms, SSDLite 40.8 ->
37.6 ms), same correctness, clean open/close; Tested-by on that patch.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board; the
submit-error patch and the PC_DATA_AMOUNT / clock / IOMMU-compatible
changes are Jiaxing Hu's own work (Armbian build PR #11860).

Jiaxing Hu (1):
  accel: rocket: Return the error when a job of a submit fails

Midgy BALON (8):
  accel: rocket: Introduce per-SoC rocket_soc_data
  accel: rocket: Derive DMA width and core count from match data
  accel: rocket: Add RK3568 SoC support
  accel: rocket: Reset the NPU before detaching the IOMMU on timeout
  accel: rocket: Keep the IOMMU domain attached across jobs
  accel: rocket: Count the RK3568 command stream in single entries
  accel: rocket: Keep GEM buffer pages below 4 GiB on 32-bit NPU SoCs
  iommu: rockchip: Keep RK3568 NPU IOMMU page tables below 4 GiB

 drivers/accel/rocket/rocket_core.c   | 68 +++++++++++++++++-
 drivers/accel/rocket/rocket_core.h   | 26 ++++++
 drivers/accel/rocket/rocket_device.c | 29 +++---
 drivers/accel/rocket/rocket_device.h |  5 +-
 drivers/accel/rocket/rocket_drv.c    | 73 +++++++++++++++++++++--
 drivers/accel/rocket/rocket_drv.h    |  6 ++
 drivers/accel/rocket/rocket_gem.c    | 88 ++++++++++++++++++++++++--
 drivers/accel/rocket/rocket_job.c    | 80 ++++++++++++++++++++++++----
 drivers/iommu/rockchip-iommu.c       | 34 ++++++++++++
 9 files changed, 393 insertions(+), 50 deletions(-)

-- 
2.39.5


