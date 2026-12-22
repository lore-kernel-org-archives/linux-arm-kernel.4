Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCC2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 16:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xss0LHbn;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=jyQ5ivrZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=q9MyQmDP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:Message-Id:Cc:To:From:Date:MIME-Version:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=H0rbbjP/HmzYfFBkmcgHy61hqfMJ5swLYJBhfhtB7p0=; b=xss0LHbnO8mDVQrLlRf7Ybw/c2
	c/c68t+Oc55th/dRtZNwceUsyjmUh3Nm0GsvvwePjNGRNabdEksb0QOf9YzekzjEutQVfj6M9bXhJ
	/GQbBIMv4Zl9EJnmDiVYGUrx3QlEIgRYSMl884MWi66IhlZwFXY2dNcPuYsXLfUWa3HSWsAnFluo7
	e5iTO3tCN3FzE3JkWSIz93BdDxO0UfxcwMNeopoDnEDbT66hi7wnj1+JXCKakptNdZcgJpCZBIBIo
	9QmBlp82uVVegGSR4bV740M7+034HwjDMEIbea4GVBBeSNaIoeFt2ELqc4oqdqOq3LZXBB126+khU
	fDAhxY6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg35e-0000000B8YA-05KR;
	Tue, 22 Dec 2026 16:51:54 +0000
Received: from fout-b7-smtp.messagingengine.com ([202.12.124.150])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg35b-0000000B8XL-0ufx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 16:51:53 +0000
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 9246B1D0002E
	for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 11:51:46 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 22 Dec 2026 11:51:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm3; t=1797958305; x=1798044705; bh=H0
	rbbjP/HmzYfFBkmcgHy61hqfMJ5swLYJBhfhtB7p0=; b=jyQ5ivrZMAKzb0iJOC
	p9SlGlAulb1f9RSMYHMCrG1r2TuMlzp5lnWNqHVPAXj5oTsT9wA8zJFMUk4btlNp
	DhhM9NigjD8c1jrCI3uzmF+YTzzkGEe1AI65gUlXMuCEvKz1CuytEWaugxURKRvM
	NrKIF8kOVEQJLXZy2Y22HaYOMX3vlIBkwD146UdZ8TZJyNPzzVtwkfkCBHdcPhsE
	XzOwwNAkMNJierLFeXOd0X6XUIp6jI+tDgIgbiPaR9FSAuo9u7i8KHC0AY66vFFd
	njNFLhOITkfX2AUA7E39tTn7J6KYipWhZ0r9Sjr1BBb6lhIacsReRTo8nPs6UOWg
	JTlw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797958305; x=1798044705; bh=H0rbbjP/HmzYfFBkmcgHy61hqfMJ
	5swLYJBhfhtB7p0=; b=q9MyQmDP6Og/TEb/O1X1eSQNXTarzL6y1iJBpIj74iIe
	wW6WZLlLvrNggb25sE2UwIVz/396M4ZUzaTXT8rJLWF6hW0VbPbtM0FLD0RfSGfd
	T7FTJpKqmRqWbc0T/K8F9ceL2EApdob4l/l7/X2Vt10autElE7frZ7+ErFQtxEoY
	NfxjFfUTK2R7HgigBptX58pAn7pw3uTstLwa2cPN8UDviEWcRc3l5Au/VE4CxNgb
	HjxDa4bLkOdGvyccqyczsxoxM+R6IZ1cgA7Hb+VEunXT4jjtAgqvS+93GcAGdNn6
	iKCdkNTXjVvQPx3S+ZLQRoFvrSoftMg+Zm3M+z3v7A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797958305; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFybS1rZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
	s=fm3:rsa-sha256:myvDQthes9nB2cX6gH4CbQmuXyHr60E3lyzVV7hYin4pFKE
	7LUweFMJoruPgKFRo8EJV7x76LXbea0/FaCmyKGDXLP6YdXsc1WK3srvZ3fXNPHk
	BptOEnQx1+LxuelNHusO11oBlvdrtWbSUQ2yuN/It0zhCBCsTlMrIrr/uqi1ZNZd
	6lDqTsz7EXjytMNguDdtsKO32ZKfUeMjWxX+MabdKi84dtjzM5aemetyFbVGND0R
	m9TAY4zWJZQZWvfvdq0Gc0Cpd8hDMw/v8IABD0uZStQAGjFBFjQOkVC/q6hdQcM1
	a8783XElWLRNBvWwJsjdRUH2kyLu5w8geic29qQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:VGpP+GFdEEEISzrtbyvrYUXhDfMN/S/d83fDw7Eal4Y=:ZJt8Q4T62gH+wdL939HLVoNVJtjMJfTs4Pyl+ZR7fx8=;
X-ME-Sender: <xms:nqoqa5n5yxd5hG2XvDWDEB2Lbh3URlrCyElW1ba-cJilEd3TFJpJVw>
    <xme:nqoqa_qPswZNe_swFZspkqauoBykQT3tlcVy6Kza8ZPiiXjNRj0qGC2Ej7c-2U7pZ
    kTqoS3_fFCzgiUv7Lg7cnWXOTrHQK65ydkuLXbE_4JbIU2HI1RkhDI>
X-ME-Proxy-Cause: dmFkZTF2MgDLEnD69sRAzfSENPc7/DqQT/1zwF6cUOMkiztMUKHaq55G1wYmU8J9uDxBQQ
    iwGdcaHdDTcoJ4gRVoNy38jTow1nj0S88KTfty0H5Zo8PJ1M2cuOuMfQb3m0az+y2Sh3vN
    mOvXXiWETHOuKwBSTwXj9vINurhsNL3wxQXQ0vAVQxEFtfDV2CMer3JX1pumBpd0c4jfWF
    tPGYE1k0Naa33k5fXY358ASSav07smiMRRRUUSaH+9taxYaGQlWaQBrS08XFcmix/KGZ3q
    KJeVBWGSjIzapO9+F96LFJwqkmDp9R70L8iBjdEMG7nExZznActl3Kmmo3bzchTdT1QJHy
    QMQVYaJWUVv2i6C034oErduUeC496fDe8PWDGYRtEE2Bc+n09PkZ+8EGlJXiP15GsyeQDN
    pIQL6Hp5XOFT5GHYhLMMPB//rQSnZ0r4Tgoj6vbBAxFc3rXdCOKZKuE9AeqDWL3nNfi6x/
    Zpq29D9ck+mXjOiyOEs5MtxmUt6Cal4JZ/+XNaXqCjVz3f5Wo/mY6tiD+LY/UGd3fJOwcA
    pms1irDyjI6sc26ZeOLUD0JOIQMwdpMVq2pxiA8/h86AfqiSBpi4yIaSyrRvTgasLcsgKa
    u1P6gRHxPzYFva9fJp2KLterzHz/RGefm7tYCG4adBQ7dpAt1ECGktAIuUgw
X-ME-Proxy: <xmx:n6oqa7TUNbmeflCcIF78cqvpPujaMRVJsSU7_jpUS1_bIToEVYkT8g>
    <xmx:n6oqazovIoLE5PJI_dsZVA1qP1ZDEN32WzDFmmpDD4JV0zGKqxwf8Q>
    <xmx:n6oqa5LKhpdMgJz-VBOm1gHclV41IYe5S2T1OFjyzTsoEbJoudnSCA>
    <xmx:n6oqa2qWnH7p5fXJxZxBKk4tKHd7muZrWdt7tlNFOcZpaL03Wd4ApA>
    <xmx:oaoqa94F-_ylkw6FkjvMCTDLaO-E9q3po2kpP3EQLkAvmNM-LJ9CLXtt>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 4FB5832A00A1; Tue, 22 Dec 2026 11:51:42 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A61n2xjKcil-
Date: Tue, 22 Dec 2026 17:48:43 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Linus Torvalds" <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 soc@lists.linux.dev
Message-Id: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com>
Subject: [GIT PULL 0/5] soc updates for 7.5
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_085151_679304_5265DEB2 
X-CRM114-Status: GOOD (  12.67  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

This is a large update from the SoC tree, about 50% larger than the
7.4 cycle that was already the largest of the year to that point.
In total, we have 1811 non-merge changesets, and 111971 lines added
but also 72595 lines removed.

As usual, the majority of the changes is for arm64 devicetree updates,
but the RISC-V and 32-bit Arm changes are also larger than usual. We
have added two new 32-bit Arm SoCs, ten 64-bit Arm SoCs and four 64-bit
RISC-V SoCs. All of the added RISC-V SoCs are in completely new product
families using new CPU cores, which is an unusual coincidence but does
highlight how different those two ecosystems are.

The largest single change is the removal of most of the remaining
arm32 board files as well as the platform support for the NOMMU and
ARM1136r0 based SoCs, which have all been deprecated in the summer
for being unused.

We previously did this in linux-6.3, which took the number of machine
definitions from from 191 to 28 and dropped 93000 line of architecture
code. linux-7.5 now reduces it further to just 7 board files and drops
another 54000 lines, with further driver and architecture code cleanup
already scheduled as followups.

There are unfortunately a few more conflicts between the soc tree
branches than I would have liked, as some contributions have been
less careful about splitting their contents along the lines of the
usual branches. There are also a few conflicts between the code
removal and patches going into other branches. As far as I can tell,
all of the conflicts have trivial resolutions.

The most active developers by number of patches this time are:
     50 Rosen Penev
     47 Francesco Dolcini
     45 Linus Walleij
     39 Krzysztof Kozlowski
     32 Waqar Hameed
     31 Yureka Lilian
     28 Konrad Dybcio
     24 Frank Li
     23 David Heidelberg
     21 Stefano Radaelli
     21 Rob Herring (Arm)
     21 Igor Velkov
     21 Chen-Yu Tsai
     20 Leonardo Costa
     19 Shawn Guo
     17 Henrik Grimler
     16 Sebastian Reichel
     16 Peng Fan
     16 Kathiravan Thirumoorthy
     16 Ernest Van Hoecke
     16 Biju Das
     14 Shengjiu Wang
     14 Neil Armstrong
     14 Lad Prabhakar
     14 Arnd Bergmann
     13 Vaishnav Achath
     13 Joachim Eastwood
     13 Bartosz Golaszewski
     12 Cristian Marussi
     12 Abel Vesa

The overall dirstat is
   0.4% Documentation/arch/arm/
   1.0% Documentation/devicetree/bindings/
   0.5% arch/arm/boot/dts/arm/
   3.1% arch/arm/boot/dts/aspeed/
   0.3% arch/arm/boot/dts/broadcom/
   4.9% arch/arm/boot/dts/nxp/imx/
   1.1% arch/arm/boot/dts/nxp/lpc/
   0.3% arch/arm/boot/dts/qcom/
   0.8% arch/arm/boot/dts/rockchip/
   4.5% arch/arm/boot/dts/st/
   1.7% arch/arm/boot/dts/ti/omap/
   0.6% arch/arm/boot/dts/
   1.4% arch/arm/common/
   0.9% arch/arm/configs/
   0.5% arch/arm/include/asm/hardware/
   1.0% arch/arm/mach-dove/
   1.3% arch/arm/mach-footbridge/
   1.0% arch/arm/mach-mv78xx0/
   4.7% arch/arm/mach-omap2/
   2.7% arch/arm/mach-orion5x/
   2.7% arch/arm/mach-pxa/
   2.6% arch/arm/mach-sa1100/include/mach/
   2.1% arch/arm/mach-sa1100/
   1.3% arch/arm/plat-orion/
   0.9% arch/arm/
   1.3% arch/arm64/boot/dts/allwinner/
   0.4% arch/arm64/boot/dts/altera/
   0.3% arch/arm64/boot/dts/amlogic/
   3.9% arch/arm64/boot/dts/apple/
   5.7% arch/arm64/boot/dts/freescale/
  27.4% arch/arm64/boot/dts/qcom/
   0.8% arch/arm64/boot/dts/renesas/
   3.8% arch/arm64/boot/dts/rockchip/
   0.3% arch/arm64/boot/dts/st/
   1.6% arch/arm64/boot/dts/ti/
   0.3% arch/arm64/boot/dts/xilinx/
   0.7% arch/arm64/boot/dts/
   0.3% arch/riscv/boot/dts/spacemit/
   0.3% arch/riscv/boot/dts/tenstorrent/
   0.7% arch/riscv/boot/dts/ultrarisc/
   0.3% arch/riscv/boot/dts/
   0.3% drivers/firmware/arm/
   1.1% drivers/firmware/xilinx/
   0.4% drivers/firmware/
   1.0% drivers/platform/raspberrypi/vc-sm-cma/
   0.4% drivers/reset/realtek/
   0.7% drivers/reset/
   0.5% drivers/soc/qcom/
   1.3% drivers/
   0.7% include/dt-bindings/clock/
   0.3% include/dt-bindings/
   0.4% include/linux/
 1840 files changed, 111971 insertions(+), 72595 deletions(-)

      Arnd

