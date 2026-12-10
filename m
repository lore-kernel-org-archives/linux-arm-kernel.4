Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3496606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wKCg53mM;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=wSvNyi/4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tgyNEtU/3gGygivIY0NpOXK60uOisqccmMLDBIcusX8=; b=wKCg53mMvCQI1m0xsO6Maxj1Sg
	gjidEKs9KH/hwwmZ29yHtOaheMRkq2g0wBuw/W0HlGidCQI2Llunmrv2FAg2pYFWyFfTON8uEwM4S
	P2l0W6CEoK63Ku5RNAYWlD87r2BLVNZ0gQ60y5BYaITXFqqfUpp5l2euialY4YUbURgs6bvuFKDZW
	mznU/eVsrJLCkTORF96oLlmcQsUF5s7OGIJuy++hyGfrYoRdegOj6GPHuODXqzbDhDucJDTNoWo7r
	YMRXgk4rdASWKLNyENeytDXha24mFJDf0n6hnLyw2LIfRYkP7aQ0gL/k3A5iRnWYILLO+RDviAtS0
	/PNfbtrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgOH-0000000FpFp-051t;
	Thu, 10 Dec 2026 15:49:05 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgOC-0000000FpDf-1sBs;
	Thu, 10 Dec 2026 15:49:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:In-Reply-To:References;
	bh=tgyNEtU/3gGygivIY0NpOXK60uOisqccmMLDBIcusX8=; b=wSvNyi/4pby/esfwX3WAZQNOcD
	WDkcpTnZW0QRRj4vxiOzNC2/eDK+JPQ4d/4wvNqiDcatihyYDroSFMKG7E4svRYBT7kg5ti+vJbTT
	8Yuzx+f/KfXDsrIbpCr6OfkJF9lGLGwNe/rmvE7yM8llpqVmo27iQrEVzPhEYEjaqnZLAsKZlVI3O
	G6ULM0g9tdf86og+IP1yqEIwZSVzt6cBeHrqVRe/ijVDiUBwzn3fPW9ay4ZvN3SXgtV0iIp2NttV8
	KIwKgX6LuAnvwWVmyxF4mxEhqaNrCZjBTQjUdVQEAebJh0KcaB1eV2sd7HTrNjs1fJASRIEm1SaNX
	FLcniVQQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: arm@kernel.org
Cc: soc@kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] Rockchip 32bit arch changes for 7.5
Date: Thu, 10 Dec 2026 16:48:57 +0100
Message-ID: <Ax_m1MJmSoi2YC0mVH7iUA@sntech.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_074900_487377_5AE452D5 
X-CRM114-Status: GOOD (  13.02  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi soc maintainers,

please find below a collection one change for the Rockchip 32bit
architecture code, that makes the SMP bringup nicer, while also solving
an issue newer u-boots caused.

Please pull.

Thanks
Heiko

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mmind/linux-rockchip.git tags/v7.5-rockchip-soc32-1

for you to fetch changes up to 4e0ee307117af04d6ef7e36cf0b36ff7252e016a:

  ARM: rockchip: enable secondary rk3066a/rk3188 CPUs via the bootrom (2026-11-04 12:58:07 +0100)

----------------------------------------------------------------
The really old Rockchip SoCs used an SRAM trampoline for SMP bringup
with the core-entrypoint mapped to that sram, while the newer ones used
a function of the bootrom itself for this.

The bootrom of the old SoCs actually can also support that core bringup
so there is actually no need for having our own trampoline code.

As the issue came to light due to a u-boot change, the remap-setting
being set from the kernel creates the same playing field for all
bootloader versions.

U-Boots from 2017 as well as 2026 can still bring up all cores on
RK3066 and RK3188 just fine, and we got rid of a bit of code too
while the smp bringup stays fully backwards compatible.

----------------------------------------------------------------
Johan Jonker (1):
      ARM: rockchip: enable secondary rk3066a/rk3188 CPUs via the bootrom

 arch/arm/mach-rockchip/Makefile   |   2 +-
 arch/arm/mach-rockchip/core.h     |  10 ----
 arch/arm/mach-rockchip/headsmp.S  |  16 ------
 arch/arm/mach-rockchip/platsmp.c  | 105 +++++++++++++++-----------------------
 arch/arm/mach-rockchip/rockchip.c |   1 -
 5 files changed, 42 insertions(+), 92 deletions(-)
 delete mode 100644 arch/arm/mach-rockchip/core.h
 delete mode 100644 arch/arm/mach-rockchip/headsmp.S




