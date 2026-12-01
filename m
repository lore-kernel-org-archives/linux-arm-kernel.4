Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0762A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 14:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YKNhifve;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=eR6Zo82W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+opvdnLLhSgebABam9CU9sskz1+VN+Kw1rAZ0tTmOHg=; b=YKNhifveA0DPP+BDq6PnRmnC6m
	jMyVTrg3nm3DwYiPiRmFeoDhNCxY2CKtWYupW4iv4tCF/T6v9/OZdP+WUhX1xXOzzGJJvGIGeS9TN
	+vbIfHQw6P+KuFQV5q41czEQbreruNj+nE5ypu51E8il6bqYxR0nU06DeOv9do/x/q2m9Ks81ps8Y
	WDtUpcXRWY0K9feBHi0MoKbaqq48vfNe6O9UWEsuGUFaLSZbMf87SmDXsJ07GkD9T88fy6gdM+LkW
	fvoPKIY2U5WhwEqDl/wUcakZ++5vCDkkivX/dpFqOmG+/UEL1dKZrFsk4QeQv63KfyRoZ15XLNSdN
	X7FJtxuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYP6h-00000008Q4I-1eoJ;
	Tue, 01 Dec 2026 14:45:23 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYP6e-00000008Q2k-3YdJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 14:45:22 +0000
Received: from dude05.red.stw.pengutronix.de (dude05.red.stw.4.pengutronix.de [10.17.1.19])
	(Authenticated sender: relay-from-dude05.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 869FA20285B;
	Tue, 01 Dec 2026 15:45:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=+opvdnLLhSgebABam9CU9sskz1+VN+Kw1rAZ0tTmOHg=;
	b=eR6Zo82W/G7RrEtReDycqIVJU4aNLLCE8tXzBJ1MgGtQ55LWLuA3qJtFaRSdnf6WFhFP7H
	olMmAQEnR/8M5YPNoYHv05FWZXPjEr2n1BQZ99CsYF9t92apWOF0sMPzWRVneidH7jCTBd
	fLBbzCt6AwQy/lBRL8ivabdGU217/C7j/JHCLb2VDFzCTBunr61xvI4EVYpBgojawqg/Ov
	k9p2bQGSpZbvet6cT4uWSflkqUno38lHvExGZuFb9nNuOxWn7Mj48JaoqHNyy80ajsGRWL
	oA+Z2Iq7VBHDH3lxZUlsmYikqGMNpFcm4AlBBMRZijNBeDKbjC65C9+WodAKbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796136318;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=+opvdnLLhSgebABam9CU9sskz1+VN+Kw1rAZ0tTmOHg=;
	b=Lob6r5WNJMdK7X3E/mxFZx29Y3MKwgrkpc/6xYu5mF3wo1oGlbhQxfc/kETSs/VCeOUbXP
	OOUFaakntX8Y3gE7mIT7dtRyisIm2tXN8oJ6DEK3GfVQyjldg9vZVWmcNSW/580sakZ9Xk
	kuKDpeZDxyRKPK9HQT8xdyOha4JvykPRkSQoOz/DJY4isziBffQ0oDSQa0QD25w5+N3CRf
	DUzqYiHledvivLWuWNq9wo1+L6AzzNtosY61PrlY+FiZpvpuGR9i/eIOEaep6yD0BVJRMN
	OIYYlC1sNAzT9YtVCZfVmQKD0hMauTOGTosKYI55Kcs7gyzd+oiWWh5DHEYlHw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude05.red.stw.pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796136318; a=rsa-sha256;
	cv=none;
	b=GgSMfyrHLtLOafIgmzGV+aBhNT83v7/Ji0cxgIZXmiEk6l6WW9xBoK/1adK5DVwHe9CyYg
	D2TwdylV+KQuVzftzHuO4Yt6Tdw8dOoXUZUFmyMS+VS5h1mAV/ir1iEpaForJkYpm6QhxT
	r/MDXnPkPPCoR0JLxiwX3WXYRWICO/lKNXNSYGJSqEUpxSYkgQydMlnoZjqxQMrSIb6I7l
	6w3qYpMSrHdX4GNLX7XL70NAL9i5Bw4dDvqEcscJ1d3wpVH2BwhJce87mjm1udkNd7NKPx
	IEyCA5y+yF9jqbD+f36rznsG/4T5XfWBvbp9jeRBjC1XRcoLwE+X5PPLiIJALw==
Received: from dude05.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude05.red.stw.pengutronix.de (Postfix) with ESMTP id 731417405A7;
	Tue, 01 Dec 2026 15:45:18 +0100 (CET)
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
Subject: [PATCH 0/3] arm64: dts: ti: k3-am62x: describe DEVSTAT as syscon
Date: Tue, 01 Dec 2026 15:45:17 +0100
Message-Id: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAH3dDmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3cRcM6MK3ZTUsuKSxBLdNFNzk1SjVANjM0NjJaCegqLUtMwKsHn
 RsRB+cWlSVmpyCcgQpdpaALbQhtxxAAAA
X-Change-ID: 20261201-am62x-devstat-f574e2e03613
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Ahmad Fatoum <a.fatoum@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 kernel@pengutronix.de, f.diener@pengutronix.de, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_064521_064225_0159FB75 
X-CRM114-Status: UNSURE (   8.80  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AM62x and AM62L SoC's DEVSTAT register holds the boot mode
configuration that the mask ROM evaluates to select the boot medium.

Software can rewrite it prior to a warm reset to boot from a different
medium next time, e.g. SD or USB DFU.

Add a syscon-compatible binding for it and define it in the SoC device
trees, so it can be extended by a syscon-reboot-mode child, for which
there's already a binding.

---
Ahmad Fatoum (3):
      dt-bindings: soc: ti: add AM62 DEVSTAT syscon
      arm64: dts: ti: k3-am62-wakeup: describe DEVSTAT as syscon
      arm64: dts: ti: k3-am62l-wakeup: describe DEVSTAT as syscon

 .../bindings/soc/ti/ti,am62-devstat.yaml           | 54 ++++++++++++++++++++++
 arch/arm64/boot/dts/ti/k3-am62-wakeup.dtsi         |  5 ++
 arch/arm64/boot/dts/ti/k3-am62l-wakeup.dtsi        |  5 ++
 3 files changed, 64 insertions(+)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261201-am62x-devstat-f574e2e03613

Best regards,
--  
Ahmad Fatoum <a.fatoum@pengutronix.de>


