Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C362606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=05r71qw8;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=EMoP6LQQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PJFioJUwHyyL49ci8OLKhSl9FiaJVPk5SVMBCtmEkwo=; b=05r71qw83b9/MYP8AGqrQh3CLv
	ziHsLCafTzl7KNE6F98j02TvPc74LajOrTYpmDxPZ7K9fUhLWaFlHX9nDuNWlxS9FFfEQE0O5aHxx
	zE6BQXxxOKs/UkN3jghnWQsHgsxifZivRbTXUOzPooYf46sx6mZbuXfDQEneO2CGEwZFuY2VLgX19
	rDqSNoMUvEaqSoLut5MMz6VqStvWxJTrgYI54Y2vpz9jB9cUMMaJLj+SqWqYFve3t6Na69HqWzugF
	2AB5sJv9cQTw79MIpnjOgcXLNBqLinBmR8okyAXk5rIXxaELzHnTzhuMJtrarpyeQMEqrNKZffJ9p
	WtGTXfyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1t1-0000000117H-32Eq;
	Fri, 11 Dec 2026 14:46:15 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1sy-00000001162-3dCz
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:46:14 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 8F9DF1A1A4E;
	Fri, 11 Dec 2026 14:46:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5A7EC60223;
	Fri, 11 Dec 2026 14:46:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4B05711ED0B63;
	Fri, 11 Dec 2026 15:46:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797000368; h=from:subject:date:message-id:to:cc:mime-version:content-type;
	bh=PJFioJUwHyyL49ci8OLKhSl9FiaJVPk5SVMBCtmEkwo=;
	b=EMoP6LQQ17MBa2CK8TSWxzC0/EMat/Ol6/0ChUdQYealU06HM4PrK5AYH6DlclmoESoqDf
	VmG2U9ZleUdmWUBNR9o+Sjw209aYLunY0J6QAce/s81SWhJb3gdJqcv4F6AouoR/IZYRzk
	OWPqcDbzoWoDwAlHoiM4p258MmXmFuhA62V1T5a+ZzIqIozfJVvqgVxR+wOJA0zxR44/oo
	dWCkKB8RepHEW3FaY21eqEiEAxpqGax7KrSzF7YzZWZK6hqEspq4GDHdKJwBaLZZrHpdOt
	CiNjRq5VNd7Ci6Fe/8kWdrG2S8xij7wSr6Ure3yPDf+jDGEKYh/15UHkEd0Jiw==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
To: Arnd Bergmann <arnd@arndb.de>,  <arm@kernel.org>, soc@kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Sebastian Hesselbarth
 <sebastian.hesselbarth@gmail.com>, <linux-arm-kernel@lists.infradead.org>
Subject: [GIT PULL] ARM: mvebu: fixes for v7.4 (#1)
Date: Fri, 11 Dec 2026 15:46:06 +0100
Message-ID: <87fqw33mfl.fsf@BLaptop.bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_064613_038507_D8E12C07 
X-CRM114-Status: UNSURE (   7.26  )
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
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Here is the first pull request for fixes for mvebu for v7.4.

Gregory

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/gclement/mvebu.git tags/mvebu-fixes-7.4-1

for you to fetch changes up to c4ed2d0162282f49aab6763eaa2f857622b0c0ca:

  ARM: dts: armada-38x: rename sdhci@d8000 node to mmc@d8000 (2026-12-04 17:31:49 +0100)

----------------------------------------------------------------
mvebu fixes for 7.4 (part 1)

Fixes mmc node name for Armada 38x dtsi

----------------------------------------------------------------
Gregory CLEMENT (1):
      ARM: dts: armada-38x: rename sdhci@d8000 node to mmc@d8000

 arch/arm/boot/dts/marvell/armada-385-clearfog-gtr.dtsi | 2 +-
 arch/arm/boot/dts/marvell/armada-385-turris-omnia.dts  | 2 +-
 arch/arm/boot/dts/marvell/armada-388-clearfog.dtsi     | 2 +-
 arch/arm/boot/dts/marvell/armada-388-db.dts            | 2 +-
 arch/arm/boot/dts/marvell/armada-388-gp.dts            | 2 +-
 arch/arm/boot/dts/marvell/armada-388-helios4.dts       | 2 +-
 arch/arm/boot/dts/marvell/armada-388-rd.dts            | 2 +-
 arch/arm/boot/dts/marvell/armada-38x.dtsi              | 2 +-
 8 files changed, 8 insertions(+), 8 deletions(-)

