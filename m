Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1457C606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1SJyk4K4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmXVk9vw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wiQcH3eNoVaakl3S26slt27VMAjbERLEXD41tD8brrM=; b=1SJyk4K4iVaZI0G5G4pdocemwG
	Gd/RWozztWNcK9TsXVxQrXfvaAagZFUgNyqyreW/MPWh6NNGF96dmMDUffI4cS3+Nciq0p+YEf/nj
	gmrWIsy9PuFcZ97ZPFW8332wOHP4nPTHKKKsl/Xs6O/cRHySzeNy+PbbPyY/0BkxP7A+Pec3IOS69
	v5N131qq1Szf17nXCNYUuOqG63stko0YijjsycwpRLwCbMZko1o2+XDy+s8CsS8OiBUuqopihn4H6
	zKU55yBzry6jYUkHF8nSQpYEBE+MY3RZ03SY1pJVqHzCOJkM6zDlc1txOM8xu6gf/6KQpBP136bOr
	tOIKzT5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTNU-00000009BfM-0Irp;
	Tue, 01 Dec 2026 19:19:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTNS-00000009Bf1-3qWn;
	Tue, 01 Dec 2026 19:18:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4558861177;
	Tue,  1 Dec 2026 19:18:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152737;
	b=zdiK3TaNtCMvIt++jXxWnY81UMlMo4rrk+mq9hTlCavKguP0ZPtC/Qb/Uo3LV+wfuvhW
	 UJ1GidXaIyj+iIrJuRnIn7ZzLiEw3R34ipHBge3k2s+H2wEuckiEiapEP0QLOMdF1m7sr
	 OAH5YFI9D1VdR3Q/6E058G6Ul2PHjVcXhC0029dQTbde1qYmMlrLhm6yfs1f+9FX2DQ2l
	 N++trlbu0cOD1PzyQiMrConyEic4ORfFWwyUzbTLz4PyrCGzLTre7fGZIA7zm/71sHsmY
	 p/hMQemh/R9Szvj/LqhNhMsEqsjTH2CJJyzqmehK+/574fF76iAVOCgoLoxygmgrgsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152737;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wiQcH3eNoVaakl3S26slt27VMAjbERLEXD41tD8brrM=;
	b=jXO1XwrRiHYU+d8EMFMi5MTKXGNlx/xNyszL6Uxc3CfBC/giigBNKV3FP8YXeGErtZCO
	 y1EI3y5EasfcFQCtttU6lg3pw6vzRYUdNmqkkEULUmqrSi7HB1XOrJl3GEuWPVSTmP22W
	 OZmDW0woQnDDxZM1ts6i/riU0XJ+h7Nldw6mp0yxYAZi8om95bF8ymEJhA3KAfVHryFt9
	 dyc7pEWYiej+VZSxS0cBzpAO8nxGxHkGurCK47aW2OrzZyHNqRZ7J6+lcs/Xy45eP2mjj
	 PLRXQe6xHF5FaRv+DBlZ4IatR+SZeyDirmPSBd4zV6O3jwKo7KqbIobFvSv5I0UsROw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC9551F0092B;
	Tue,  1 Dec 2026 19:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152737;
	bh=wiQcH3eNoVaakl3S26slt27VMAjbERLEXD41tD8brrM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=HmXVk9vwYoNfrmnb9VSB1SmMWrLPNAPx9vAazGyPc1EHvqGMxxgX7uYRj7PquPci/
	 P5ln+V0EnDDl0rVhMy+di6d2GYYGyr9PEY7ITxn+rPWNyV2xG193Go9eN8M8XibPdU
	 aUc1QnHezlLIek8cVT/jtOVszbheX4rADYWdZoMLcg9PKKTHhuZz3hE+8dJnLmACG2
	 HJU6uLdzwl1PdJHz6iy781E6yK7y8Nddl29ZqF7cd4fw5fmQel6cUOawV2PANUbaZ1
	 790dlftFdOwX9VC7sEEbiRo6On9/Vqkf7Kpbun358OUwCD8//fO6YZ5lbzrCODXcMm
	 w28ftgALI3xOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B59754EF3F;
	Tue,  1 Dec 2026 19:18:51 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH 0/2] serial: owl, uartlite: undo clock setup on probe
 failure
Date: Tue, 01 Dec 2026 23:17:50 +0400
Message-Id: <20261201-s2p-tty1-v1-0-731a5142143c@mbzuai.ac.ae>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqAMAxF0a1IxhbagApuRRz4STUOammqKOLer
 To8cN+7QCgwCdTZBYF2Fl5dgskzGObOTaR4TAbUWBrURgl6FeNpFBHqXltbFlUHKfeBLB/fVdP
 +lq1faIjvHu77AdEPtRVsAAAA
X-Change-ID: 20261201-s2p-tty1-ee20b0ff657a
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Amit Singh Tomar <amittomer25@gmail.com>, 
 Peter Korsgaard <jacmet@sunsite.dk>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-actions@lists.infradead.org, 
 kernel test robot <lkp@intel.com>, Dan Carpenter <error27@gmail.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152730; l=1090;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=DLxifTmAAGKi2fBcm7TXInnm6bU4yzThQR4SO4onmyk=;
 b=e/9ICmByHHXXMsSF5APpMoyWlaUrpfwig65AxzzB+7svsEqyF4jGsmBJYsVoVum6Oh44uGSG/
 B3Ag7GRKMVDBwI4FUXAiFbTp9FeAC6+OVNO3zenRdrQvx3jOdDjZ1Hr
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two serial drivers leave the port clock enabled when probe fails
after enabling it. uartlite also leaves runtime PM enabled.

I found these with spec2patch. I model-checked the probe and remove
paths of each driver with CBMC against formal specifications of the
kernel APIs they call. The specifications are checked against the kernel
source, and some of them are proved in Rocq against a transcription of
the kernel code. I also checked lock usage separately. With the help of
an AI coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.

---
Arina Kharlamova (2):
      serial: owl: Disable the clock when uart_add_one_port() fails
      serial: uartlite: Undo clock and runtime PM setup on probe failure

 drivers/tty/serial/owl-uart.c | 4 +++-
 drivers/tty/serial/uartlite.c | 7 +++++++
 2 files changed, 10 insertions(+), 1 deletion(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261201-s2p-tty1-ee20b0ff657a

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>



