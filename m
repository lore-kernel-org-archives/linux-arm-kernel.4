Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FAB9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 22:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gx6OVizA;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=WtOgEVA5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Subject:References:In-Reply-To:Message-ID:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=55CNQA/AUDte5fFaY1d2wPZHHdhqPFxVF8T7GAQv7dE=; b=gx6OVizAClF3qO
	jCT7ut85VtT7y09qDkbm61RWK86Y4wIDwZeSVlIZEu4ZOnNJLe7SvkQbKvcrP90pWrj0V6kMXCI8N
	ue5wITXdOm3AhKelujzkSXnn1vEhrrFKZqPxrzCOJpoYXKPGpFXOo9/gc4S4UUZBTaPizyMVf3bjh
	ohvNyPNwcaAwHZm271KtENcYP7TLycTONnTIKNAOY6DiFZwQG0ekDGAcM0CXSH64dPwzYwMQOV5sZ
	Nq4ulOtBijJ2jyJeLb3PGjUGcdjmmfZN8kcFdUbHa9U+4eJzVHU5mtQKsL0NT9sbIvytmSv1ldiDW
	YEk3WuQXUIF8XR9kh8YA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgUzB-0000000EA4k-0tnh;
	Wed, 23 Dec 2026 22:39:05 +0000
Received: from sender-op-o17.zoho.eu ([136.143.169.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgUz7-0000000EA4L-2LDN;
	Wed, 23 Dec 2026 22:39:03 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1798065534; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=aRtQ1zGt22MuNUsKz80aVIRpKpaha4IztL/tPda8QKL3e2iLgPMIyfASHIJOA67fqxU7DMRDqVP8+XrQlaWLeEIDJ/emJiSjicl9UkVxEPt6BuP5JQ7itspQeS57QySFM1OeHVOmizB1Q2S4VQ410doW0bMV/rxsN303loSoeXQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798065534; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=55CNQA/AUDte5fFaY1d2wPZHHdhqPFxVF8T7GAQv7dE=; 
	b=jn9AN0n+HYlrrSq3lwMgzTlOBmPD+SJgwawnBoV73ZvGeLv7o1iLWoVW9OFjA12urNzgMFOTe5jrkrTGpQSvSYMitn2D4txJY/JFDM82wURjmgG7hDSOQlbA7ZC90BVE51c3xyqhOJH+GL15zdW7YFJVMvFz5k3VLq1C2891Ezo=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=WtOgEVA5mBeSWfYlv8lKwfVHjMjdn2E13+FWhKu5lxbAZ4tNer8wP0vjU3wFt25d9Vf6Xk7MRH66JPW2Ksj9h5hcv/zp4IbfOxM9Ayl3x6fjPAuV7PwDnX3ztjHgArLHgT8rHJfQAKIAcnbbxNSvfAPlOSkISHP82bAB7WXAzXU=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=55CNQA/AUDte5fFaY1d2wPZHHdhqPFxVF8T7GAQv7dE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1798065532842804.3253082350817; Wed, 23 Dec 2026 23:38:52 +0100 (CET)
Date: Wed, 23 Dec 2026 23:38:52 +0100
From: Luciano Nery <luciano@lucianonery.dev>
To: "Will Martindale" <wmartindale@gmail.com>
Cc: "Florian Fainelli" <florian.fainelli@broadcom.com>,
	"Stefan Wahren" <wahrenst@gmx.net>,
	<bcm-kernel-feedback-list@broadcom.com>,
	"Rob Herring" <robh@kernel.org>,
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>,
	"Conor Dooley" <conor+dt@kernel.org>, <devicetree@vger.kernel.org>,
	<linux-rpi-kernel@lists.infradead.org>,
	<linux-arm-kernel@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Message-ID: <1a2a50eafa8.125d72c0832434.2963462842972043228@lucianonery.dev>
In-Reply-To: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com>
References: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com>
Subject: Re: [PATCH 0/2] arm64: dts: broadcom: bcm2712: rpi-5: Pass the
 Wi-Fi and Bluetooth addresses
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_143901_890010_018A806E 
X-CRM114-Status: UNSURE (   7.41  )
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Will,

I tested both patches together on a D0 board, which your cover letter
says you could not boot.

Board:  Raspberry Pi 5 Model B Rev 1.1 (2 GB, BCM2712 D0),
        bootloader 2026-01-21
Kernel: linux-next next-20261221, bcm2712-d-rpi-5-b.dtb, loaded by the
        Raspberry Pi bootloader without EDK2

Same kernel image for both boots:

  unpatched: Wi-Fi is b8:27:eb:74:f2:6c. The Bluetooth driver reports
             the default address 43:45:c0:00:1f:ac and BlueZ lists no
             controller.

  patched:   the bootloader fills in both properties. Wi-Fi has the
             board's own address (Ethernet + 1). Bluetooth powers on
             with the board's own address (Ethernet + 2).

I checked the addresses and that the Bluetooth controller powers on. I
did not connect to a Wi-Fi network or pair a device.

Tested-by: Luciano Nery <luciano@lucianonery.dev>

Thanks,
Luciano



