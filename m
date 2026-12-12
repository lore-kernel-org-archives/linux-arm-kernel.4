Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45303606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 06:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZkJZ/EuY;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=I0Jy1vdm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Date:Cc:To:From:Subject:Message-ID:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RrscvMjy8YndOeEcdCZVae2MKURrneA5H3IY8RQ2XNs=; b=ZkJZ/EuYbGxdlZdSRpVoC1QrMb
	NZTtTNUki14Pn355qwbuy6qodvEv1eyJtPpu/qbfuNLuANx/gBsm2D2kSAuNQdgl86ChVJz1YQ3em
	d12ZyNILDUikHiO897FXQ3InCGjM7mEYjD7xwqZNmW9/UB8MAX/TjxQv2RhI8J6X4H4IGZJd9YnJb
	WyW4S8cc4kTS7NE6Hf2UnZnuvJfm1r5JEOcc3WUgFGVmUjeg4ZsBFItkRCFkDJyTsbpp3lDcbXM3d
	dS2SzlzSV5L1Nu8rQXj5HDI40duIdJGB36bcPMztHReaUSMEwS725JDmXHUxp8g5ai5KlTNpF6GlF
	948wkIaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGkR-00000002biw-0dbU;
	Sat, 12 Dec 2026 06:38:23 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcGkN-00000002bic-3A3T
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 06:38:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1797057497;
	bh=RrscvMjy8YndOeEcdCZVae2MKURrneA5H3IY8RQ2XNs=;
	h=Subject:From:To:Cc:Date;
	b=I0Jy1vdmKOmLQ+NZ/Qu5t2wbDnVeBBknNNLQe/LrNLAKVk5qtg6mZqN7t90zzmISj
	 1YdamkUc2rez62JwN2nds6zAu78a1wq4TZZbEhRdZB/RV8KaZ2zZiDEc/1k5B2Aqc8
	 fQ93bwelhRL121Fa352UtkJk9V9X0KvqmvJnkXu/GuqUSMHD3lCafNN9ANBTdeMx37
	 b45iR24cbC/POc73azBvkgYutODHVRAmnRMQhbBS3a4bvRAi8O4H7TN8U+opP4FZ1v
	 nBbj5vqOwUcnmHEqKaw9Bve9mIXgsp8DjQuM4o5MHhO8Vz0BqKNTbwkXX6wagnOzgS
	 LxnEkTrBgVBZQ==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 4383B60866;
	Sat, 12 Dec 2026 14:38:17 +0800 (AWST)
Message-ID: <16cef29f19d4844fa4817c7c05405a7b19fd34a6.camel@codeconstruct.com.au>
Subject: [GIT PULL] aspeed: First batch of arm64 devicetree changes for v7.5
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: soc <soc@lists.linux.dev>
Cc: linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, Joel Stanley <joel@jms.id.au>
Date: Sat, 12 Dec 2026 17:08:16 +1030
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_223819_992285_DB0CBEAA 
X-CRM114-Status: UNSURE (   8.64  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello SoC maintainers,

A couple of updates for the AST2700 here, chiefly the EVB flash layout
change to accommodate larger kernel FIT images. As discussed below, I
feel this is less drastic than it might otherwise be as it's only the
EVB that's affected, and better to tackle it sooner than later.

Please pull!

Andrew

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4=
:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bmc/linux.git tags/aspeed=
-arm64-7.5-devicetree-0

for you to fetch changes up to 5a0befde4391369359c16ea3884d55b801ff4179:

  arm64: dts: aspeed: Enlarge AST2700 EVB kernel partition to 12 MiB (2026-=
12-10 09:39:51 +1030)

----------------------------------------------------------------
aspeed: First batch of arm64 devicetree changes for v7.5

Significant changes:

- Enlarge AST2700 EVB kernel partition to 12 MiB

  The 128 MiB flash layout of the AST2700 EVB reserves 9 MiB for the kernel
  FIT image, which is no longer enough. With the LZMA-compressed kernel and
  ast2700-evb.dtb built from mainline at v7.4-rc1-132-g05441d697f7f using
  aspeed_g7_defconfig from ASPEED's SDK [1], and the phosphor initramfs fro=
m
  ASPEED's OpenBMC SDK, the FIT ranges from 10.8 KiB under 9 MiB to 69.1 Ki=
B
  over it across GCC 13.2, 14.2, 15.3 and 16.2.

  [1]: https://github.com/AspeedTech-BMC/linux/blob/76457d3afe2bd4022ca82dd=
9eb8fc48b84f0e9ab/arch/arm64/configs/aspeed_g7_defconfig

  The fact that it's the EVB is a mitigating circumstance for the breaking
  change.

Updated platforms:

- AST2700: Add reserved memory regions, fix ADC trimming by specifying sysc=
ons

----------------------------------------------------------------
Billy Tsai (2):
      arm64: dts: aspeed: ast2700-evb: Reserve coprocessor, IPC and VBIOS m=
emory
      arm64: dts: aspeed: Add syscon phandle to AST2700 ADC nodes

Chin-Ting Kuo (1):
      arm64: dts: aspeed: Enlarge AST2700 EVB kernel partition to 12 MiB

 .../dts/aspeed/aspeed-evb-flash-layout-128.dtsi    |  6 ++--
 arch/arm64/boot/dts/aspeed/aspeed-g7-soc1.dtsi     |  2 ++
 arch/arm64/boot/dts/aspeed/ast2700-evb.dts         | 36 ++++++++++++++++++=
++++
 3 files changed, 41 insertions(+), 3 deletions(-)

