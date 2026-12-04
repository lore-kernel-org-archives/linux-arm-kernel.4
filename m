Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D1A606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m2VDscvR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCreXQjD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9tE7w3e0IX69WfEplQpC1wty5DDKgYPfmAS8C8JQP94=; b=m2VDscvRM9xUGP/oY9E+sfR7/9
	PzqFCHwn4Co/VgQ+PbqOks2mwl8Iznv/G1Fs8sYrYHkHirEnc0oXI2UFHbL4uVY8G+c4p56NSYAmX
	RxSC+kiB+gaUNOgh4noVqdgIR1X1eYozK6x6L/csunLpNTTgD0ztMBqnqQwSalSJfEY8sfZKU38cs
	gBZMqNsrJ+85SNzQymq9CUJO3tk+ztgY8qboCxUUJzD0Wk3MqNQMyc1InhImVlbkcODBiGdG24t70
	XYOldCYZQMN+FFqq4tEk4OqNE3YZkiCnjaZNz+NlsouQYLTuJ6DtvZy+4sosin/RpSgz87YvefrGJ
	zpedpwqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQWT-0000000HXAU-211h;
	Fri, 04 Dec 2026 10:28:13 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQWN-0000000HX7w-272A
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:28:12 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso6055125e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380086; x=1796984886; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9tE7w3e0IX69WfEplQpC1wty5DDKgYPfmAS8C8JQP94=;
        b=iCreXQjDNfrxaTWJgGqf+apCKNNYfdZFhiZ/e7nHofO52etJPFyiVRlFyskjX5IfX3
         KdL2vsDQXvTTGFOUNEvzIsxxHAuoPPjP4nk5jdACpyINFWDW8IxuvuUZI6YajYhYocUC
         UdJG0ebSbDb7suvepitBliqBY0lFRJ39GP/hspY69F0ydU1PYKF4DFsfmriqtQyjFuN0
         Qei5kbYSZNLlAzuV5+kCJAYEMiFk/rRWCf5xruHzpMuqX68WoxyGEJ0Afz0WYFm7ouPo
         xGGa3iiPuuIQCKmEjAb/8cYs+YSrfU5iw9+z9H+bc/KWE2qm0XAZLDgbN56rg6g6bfep
         XI5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380086; x=1796984886;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9tE7w3e0IX69WfEplQpC1wty5DDKgYPfmAS8C8JQP94=;
        b=zlQEocVJZFT9EWISBseHIvBbUICGbOEs9fYddgL2a9O8U87B0Zgh1vtI1S+LQQxfDs
         8d+sNvdYUy5ipbmUZWmsT7RxdJC/2HYWBF48BFLnUCYvksR9U7LoIMgWcJ1btsaqq/xf
         g66n6SBvnlGEbb7Wc+pd2bvpmUmw/QcicERBmguy2otw/vF+2+z0CoAc8km703IhUvT2
         y5/B1X4dnhFFZFDO81+C5b5ekfvK+TVgTBGAL6k0CAgvNWRwsY0Zhn5lEiSf8oHFc8tP
         iw8tjQrPiotYjPOy33TEO2LJzwGh5oaF94uRBIGkqHDn/RmyLaAq9cgHzc9nqPCQVsRx
         LQEg==
X-Forwarded-Encrypted: i=1; AL+hErEDS9vMLRnWB3oPwBcu3riB9JuodRVb/ADprrHNfhipeP9OFCKqD/oTc9VhnN7yTzzaX3BYAaII8RpZ/HubcCpW@lists.infradead.org
X-Gm-Message-State: APuU4Z82CO3BZSm7gEOjen4fIGLAXvUCiooBSrNQUZaLCimEXyGoqGO2
	VeXsXIIspaPOYHTKdDTVDd3FvIqLhUJu7L5Q1B5ar33U2ECZDFrOCu8=
X-Gm-Gg: AZFdTZfnAsefrBktOdQ4KfnLOHBdnLpg56vUX5QV3W0DMxtm544yc7OIuZtZW1Ub3kL
	AFeO1qwAhd4vbGqCp2k8Nbwwmq7m1/dswXF1ODzEV9+QDLSEnX/CY2MKTmzokyXxCAdSSmcl8QM
	NmovYjZsGgUVi9w4IsilDyk95lIXPWYiOdhcg+lrzA2qKmAL7qtvwcKsy0yF+1JXYu4i6u/YFaO
	nhOfVvoEb72RYlp2gI69OOr5b9jnCcQ2d8Y1vpzIuAe8f3MmORUQxf7IyEnO0hNd19pj92/LJTQ
	Q87KR8uc8NiKRzEtmgmddgkoPQvprZ6m/3OHNlN8sczP3AwcpL3QdEySUTWJS9jpPfUjPmV4qUj
	zR0Td2WXxO5nn8AEMHqgd1XO9+JrM1XvxknFQmYG3YDVdrK3oXE/rju/VgQEBu2F936LMWJhukI
	pTojFYuMxLXQBVZcr+qeQPU8P5LAEVPoFh+4STeBg1Y7mOStiz/A87h2uZ+uotZ2BqIjW0vKrJ4
	92d4LFwX4NBd2ww0abrLF+Bc1gqOW+bbaI8We4R5rwWEJBsz8jwKQVQNDp77fVilXSH3BKkW0Sq
	FZBQy95g25NUI0JtM8iV7dYrDzsg/7PlSzKEw5D7D/6h/5t0ivx+smgIpo8S4hV5k6y4qqaUJoy
	WTvRnrRBihNFLV6kK
X-Received: by 2002:a05:600c:8b4c:b0:4a1:df52:3e36 with SMTP id 5b1f17b1804b1-4bbeb8cf4eemr28408735e9.27.1796380085367;
        Fri, 04 Dec 2026 02:28:05 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm157625515e9.14.2026.12.04.02.28.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 02:28:04 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Andy Yan <andyshrk@163.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Damon Ding <damon.ding@rock-chips.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH v2 0/3] rockchip: keep the bootloader framebuffer mapped behind the VOP IOMMU
Date: Fri,  4 Dec 2026 11:27:50 +0100
Message-ID: <20261204102757.47697-1-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_022809_024104_678DE798 
X-CRM114-Status: GOOD (  20.14  )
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

Hi,

This series keeps the framebuffer that the firmware leaves on screen
mapped while the kernel takes the display over. Patch 1 makes
rockchip-iommu report the reserved regions from the devicetree. Patch 2
lets a VOP2 node carry memory-region. Patch 3 maps the same regions
1:1 in the DRM driver's IOMMU domain. Tested on a ROCK 5B+ (RK3588)
started from EDK2.

Changes since v1:

Patch 1:
 - Drop a direct region that does not fit in the 32-bit IOVA space,
   clip a reserved region that crosses 4 GiB and drop one above it.
   A dropped region is reported with a ratelimited warning
   (sashiko [2]).
   I did not add range checks to map/unmap/iova_to_phys: iommu-dma
   allocates below aperture_end, the DRM drm_mm covers only the
   aperture, and the core direct mappings now only see regions below
   4 GiB.
 - Shorter commit message (Chaoyi [1]).

Patch 2:
 - Commit message reworded, it overstated how long the mapping lasts.
   The binding text is unchanged.

Patch 3:
 - Keep IOMMU_RESV_RESERVED ranges out of the drm_mm without mapping
   them (sashiko [3]).
 - Round in one helper, with the smallest page of the domain, like the
   iommu core. A direct range is mapped as the core maps it, so the
   head page of an unaligned region is not mapped. Every range is kept
   out of the drm_mm rounded out (Chaoyi [4]).
 - Merge overlapping ranges, so the union is kept out of the drm_mm
   and each direct page is mapped once (Chaoyi [4]).
 - A direct range that overlaps one with a different prot is not
   mapped, with a warning; its hole stays reserved.
 - Drop the comment above the collect function and shorten the commit
   message (Chaoyi [4]).

Test, on v7.4-rc5 with this node added to the board DTS by hand (not
part of the series):

  reserved-memory {
    fw_fb: framebuffer@e6810000 {
      reg = <0x0 0xe6810000 0x0 0x00e10000>;
      iommu-addresses = <&vop 0x0 0xe6810000 0x0 0x00e10000>;
    };
  };

  &vop {
    memory-region = <&fw_fb>;
  };

With the node, v2 had no rk_iommu line in 2 of 2 boots with the fbdev
client off and 3 of 3 with it on. The VOP group lists
0xe6810000-0xe761ffff as direct in reserved_regions, and there are no
warnings. I watched one boot with
the client on: firmware logo, console, desktop, no lost picture. The
rows without the node were not rerun. In v1 they had errors in every
boot: v7.4-rc5 3 of 3 and 2 of 2, series without the node 2 of 2 and
2 of 2.

Not tested:
 - No devicetree exercised the new paths at run time (reserved-only
   region, region above 4 GiB, unaligned, overlapping). I checked the
   merge and rounding logic with a small userspace test and by reading
   the code.
 - 32-bit ARM is compile-tested only, with clang.
 - No 16K or 64K page build.
 - VOP1: only the VOP2 binding allows memory-region, so nothing is
   collected for VOP1.

Limits kept from v1:
 - The direct region stays required for the life of the device.
 - The mapping stays until the domain is freed.
 - A late bind as a module loses the power domain of the VOP.
 - Nothing in mainline writes the node.

The questions for Robin in v1 [5] still stand, except the 4 GiB one,
which patch 1 now handles.

Checks: W=1 builds of rockchip-iommu and drivers/gpu/drm/rockchip are
clean at each commit, on arm64 and on 32-bit ARM. dt_binding_check was
not rerun, the binding text is unchanged from v1.

The patches and this letter were written with Claude (Anthropic). I
ran the boots on my board and checked the logs.

Thanks for the review.

[1] https://lore.kernel.org/all/e725f663-43ab-4011-8635-f59eb016d148@rock-chips.com/
[2] https://lore.kernel.org/all/sashiko-outbox-249243@kernel.org/
[3] https://lore.kernel.org/all/sashiko-outbox-249247@kernel.org/
[4] https://lore.kernel.org/all/2e35a072-45ff-4438-a5d9-cd67cf8d1424@rock-chips.com/
[5] https://lore.kernel.org/all/cover.1796334467.git.pavone.lawyer@gmail.com/

Francesco Saverio Pavone (3):
  iommu/rockchip: Report the reserved regions from the devicetree
  dt-bindings: display: vop2: Allow memory-region
  drm/rockchip: Map the reserved regions 1:1 in the DRM IOMMU domain

 .../display/rockchip/rockchip-vop2.yaml       |   6 +
 drivers/gpu/drm/rockchip/rockchip_drm_drv.c   | 227 ++++++++++++++++++
 drivers/gpu/drm/rockchip/rockchip_drm_drv.h   |   6 +
 drivers/iommu/rockchip-iommu.c                |  32 +++
 4 files changed, 271 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.54.0


