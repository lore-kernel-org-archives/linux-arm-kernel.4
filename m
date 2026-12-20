Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B39C606A336
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 14:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oW+a3KER;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7FwU8nm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qzaLPgdnVg4I9xv1UFOlosFv0boyRuzY2WMcuLu6Kcw=; b=oW+a3KER2ih/6t5wBZsHjVazVc
	3YMLlY8Wi44SuWt0pesHOjE3z2gtqLOwkyn7c0IOWuGEPi7oaS9KRaV0al4cv7E8q8u+Ow77CLK/f
	V+MI6/eLlYxrRd3M50UjmgJk52wBJlS1R14ahnILhy5MWZWuyrgdjo76kt0V1a663s3hxKfyZnMge
	+atBxyYnyRHmbPmrUtB0cB8+W5+9s3x2BfJPwaWQMRQdjd2v57VVgKWpoEIlQS/J7SF14Hc//a8gB
	Zn56QL/G9E/H02v3mgl9j0vGBV8YaUiayZuPOhXqX/zTI5PDGjS5ZakBhyegbOtek8r/geWf5gCPr
	nIe99lZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI4i-00000006LFy-1eb3;
	Sun, 20 Dec 2026 14:39:48 +0000
Received: from mail-vk1-xa2d.google.com ([2607:f8b0:4864:20::a2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI4f-00000006LFX-4A9V
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 14:39:47 +0000
Received: by mail-vk1-xa2d.google.com with SMTP id 71dfb90a1353d-5f1d7e6b5f9so951673e0c.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 06:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777584; x=1798382384; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qzaLPgdnVg4I9xv1UFOlosFv0boyRuzY2WMcuLu6Kcw=;
        b=o7FwU8nmukVy58AaGbhJCm+SlYge+n2qkgKoBVK4q82sxbMXNdo17yPSdcjr9kKy5x
         8fi0hMiAFMVidqnvch9j0CaG4qmRc7JF94Y9fLTaoCABuSTEl+GS4Yv837A0ux+CnD/W
         W0leBYDIYBNc82lrMRlgwUV1GPwBBjiOUoCg03dvUM6+F9hWwFZchMcHeTk76fveE1Ov
         06Xv2iEc9iQtZYiNq5xwTkR3+32rubYPc1HTc54KfkFjHvPlCgzc/7cjK9BBWZzLTzov
         ITctdF+kmljkjYafalH5pPagbQIpJ+Mj+vhumiISq2Tv5kHCraMD/EeGFm9e3Mxx3g34
         w9gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777584; x=1798382384;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qzaLPgdnVg4I9xv1UFOlosFv0boyRuzY2WMcuLu6Kcw=;
        b=suvJobJp5Kyt6DpUVGcbZgLaWhScgI4VTmO73clj8j1LSGh3eb3zkczHQrNtviRbtq
         LR5EKoUOgbzWHtrp9I7BCh+nmvzRR7mtQZJT6dkoQIkeyryAlTNawJCdogSOYQYZibwh
         0eLnc0N17YGCzm4yIFxwEBaq57yaC7QhMZ/lpyp8wHtw1k8hGZmeuqv4u3BACUxr4lsA
         6XdMHKW0LWlekzTL1ZrRJEy9KLJw+w2G8HGkmfQ9TyPc3n2pETP+UOl4WrMYRY0Z2JRe
         s5i7ypxnz7fLH/Uhr0of40kMnWoXrgHpcL616v+KOfeVGtZsCbGQZCaC+ZApZuBca5G8
         scZw==
X-Forwarded-Encrypted: i=1; AL+hErF+GMHpHejfaqpRGgX4fRdH0uPWOTdRf2AckHwfMyY9ug9Y7SP1FBKiEakipAdCr5qMkcpUdEl51mb4mQURnbgy@lists.infradead.org
X-Gm-Message-State: AB4q+uHXj4X1vcDzeEWxU24jkSv5DcMSXBOcYqO6CQqfT+RDov3G+4lL
	HJQVS5EUe1Id7BLtDlTOSCKKdzzHy/PC/h3LzsJTJFK20IzU3Vs5oHVW
X-Gm-Gg: AZFdTZcJ3iNt9Q5N2xdjKZxcX6xMznhSxhNYYnPEAtX5vZSogw9FdXJuvR+rUkl6C3C
	AznSIgvFlTdgvhxyf75tjKZfWGdGJfuNwT7URG5cP2QwAPyoPPwC0zX3mpxsayg3Jkm4TXEv79q
	0efdEzsR/wYoenlWR4h9rVxwMOix/i6uHkKoqBan+NokGt26KDm2+uMrF3GfNN0ixOIGZq4GLSo
	6aFbdYIpH2M+8EIxaM/CLNWLok/eK/wC4iKV8fNpCoAXQi1DGI3irT5Lj0CUv48fxUEaVb/81vZ
	JuoWC4ZPZKgO70pNlMOKcddPNpopP43IgH51DB6d9YpRBaOTpy2rHUo8Iqmp7eQX7KtTXqzHUxd
	TxO+4hGdwk6DwXloM4k4Yf9cqk8ASsWAP3iq4ODGppBpozAwJDDDliCSB+Dkatm6JIIdRWArsf2
	JbukZDg9yJD+ElPvi5Sws4saf8sK+kI9kPjegRDRPszg2m4PODGMKAqWhTQ4cbrY+UKbSoA8Gwd
	q/7zLUkdhoxMYcZjm7ABKCNy+4KIOkpkeYXu9num9BFoo6T18DcGRR8wiGishJlqwSser/tCgZM
	RSLOjeKurjBe2D95ygtM/D0fAQyNhpjD5pvzyEHXC+VpE5EuR2GCh3JcjoE7dNEVI81hzMpr1C8
	diMupRnDfZsGVeBueiO7FoXwM+ruk0y5+tF5OX4aeXfgu+VzTL8vVEegip6cTxVsfLH0cnOXxL3
	hOO8WxSryODe9KHOWj+Hrm3A==
X-Received: by 2002:a05:6122:3a07:b0:5ea:9ec6:72b1 with SMTP id 71dfb90a1353d-5f1d89989damr1452990e0c.23.1797777584463;
        Sun, 20 Dec 2026 06:39:44 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:39:44 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Russell King <linux@armlinux.org.uk>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 0/6] ARM: imx: check ioremap/of_iomap return values before dereference
Date: Sun, 20 Dec 2026 14:39:20 +0000
Message-ID: <20261220143926.15706-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_063946_039119_BA7B02A6 
X-CRM114-Status: UNSURE (   7.42  )
X-CRM114-Notice: Please train this message.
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

This series fixes missing error handling after ioremap(), of_iomap(),
and __arm_ioremap_exec() calls across arch/arm/mach-imx/ where a NULL
mapping either falls through WARN_ON() or is dereferenced directly.

All six files were compile-tested with imx_v6_v7_defconfig and checked
with scripts/checkpatch.pl --strict.

David Maximiliano Hermitte (6):
  ARM: imx: pm-imx6: check __arm_ioremap_exec() return value
  ARM: imx: pm-imx5: bail out and clean up if ioremap() fails
  ARM: imx: anatop: bail out if of_iomap() fails
  ARM: imx: cpu-imx5: return early if of_iomap() fails
  ARM: imx: src: bail out if of_iomap() fails in imx_src_init()
  ARM: imx: tzic: return -ENOMEM if of_iomap() fails

 arch/arm/mach-imx/anatop.c   | 22 +++++++++++++---------
 arch/arm/mach-imx/cpu-imx5.c |  3 ++-
 arch/arm/mach-imx/pm-imx5.c  | 20 ++++++++++++++++----
 arch/arm/mach-imx/pm-imx6.c  |  6 ++++++
 arch/arm/mach-imx/src.c      |  3 ++-
 arch/arm/mach-imx/tzic.c     |  3 ++-
 6 files changed, 41 insertions(+), 16 deletions(-)

-- 
2.43.0


