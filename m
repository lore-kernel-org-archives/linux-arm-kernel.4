Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829CF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uqnTAI8T;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=r7hQFHan;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=UOWt5dWE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nvS59nhjKYU/m08JYAJjA3ywaHJK/BZ47moQ4YvdFhM=; b=uqnTAI8T32G/51
	scYSKrkMDDFJmWBN/FYjTk+84EDCLy+xML0WvdJe7S22GNEo/aYyXp/gBkHcwtRNqJYTfBvssodX1
	337bIX8tRwibkBVk4+O0GqY2mV01TVcTbatWeBQUqiI1yxF/HfZ5CwXi0K9fqL969OKAi1jxyKNV/
	+fFoJ+GSescFvz+kIanVSNOWclRM9Ed+53qU27i3n4h3heC+55ZSqJX1GDe9lxDfVkIMhA41qMhGQ
	UP7lmppwuYB4/TiLPN5W2uGsF2yTwfILVugBRr4i9fS3Kvm9uM3V1cWO3S/7IYnHF+xuDcBhGUVCF
	RoPP3k9XvkCT+SF2wvXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb08H-0000000A0hz-0Uj7;
	Tue, 08 Dec 2026 18:41:45 +0000
Received: from delivery.antispam.mailspamprotection.com ([185.56.87.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb085-0000000A0fR-33JH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:41:36 +0000
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1796755293;
	 b=Aky5KkxROri4L1dTUTIu0mtNVhES9huHdv2hZ1UkMT3Ur4AKrXHkCqsljDoOEJhLPcwQ/8j9tP
	  UlEfWprfPn8sfn2ZUPKXOirtoilyn4kNroPp/i/AdPVTSFK0W8g+59eB1WGsvFuycHfv6qbbzB
	  U5P4qdyoIry/uQTGyeRLblO36BYR5+rHlEIlYt0iy9ju2+LuDiYBvL0ltUNQbiZKKALZfhM2q1
	  4bz+pK/+RwofxAV0nqRO/V6FBopCBqwRnp9zuGJIIBx+mIMQUkiTWmTcynlbe9FGpDwFDIMuWg
	  avFowFR/6+H8Abpq8pGXNrWlsOF0qdgwQNo3Lhcs5axeeA==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com; s=arckey; t=1796755293;
	bh=U0lU+UQhIKtDq/hVFdLMkOoak/Vv2VfqMNP7vtgtT/4=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=Y+2EQQKbaGFlktNeOOJg0OB6Ym5YuEu/PAe8IKngbB3fq9O2PM12XsVjZu6WxoDo9YKOvP2opZ
	  CKjxlyJf5agnJd8xd8lTx/a0EV+XtFHiuzXeTCs9/9RRAnx21uBpcFSU/5Sn2HxjcTYelrK9TG
	  0tdbVLwNGnA6wM+XA959ayDarAJuQMOjKkvxXT44F2FFea+AXWdIL8PZpRhbZNneYDUp6RsL1N
	  oQjMBtn1+XNq3FcZgvWd14iGr1kVPZgsJuQNPjJbYIb+zDOCuKTLF7H4hlLZSOSDDfOjaXkMzz
	  XUMLeJnsR38JobnUAUnvjnTa6vcCmnAlRFI5GCLoFl/wGA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=nvS59nhjKYU/m08JYAJjA3ywaHJK/BZ47moQ4YvdFhM=; b=r7hQFHanMYWLTLzmOmXHQoK4+g
	sepy67FY4bbfzGBZ9drlmSMgtELBPpjuiV6k8ny3W3BKtvyjjhAYuaTamrdSPdR946B0+3U/CY4A8
	t/xGa4M4N8xEu8ckDbsszCkqd1JVWFcwZorCZJDmOeYCni3dVM6gWxyJcLq1M+/g+7aw=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-dx93.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xb07v-0000000CtnS-30fd
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:41:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=nvS59nhjKYU/m08JYAJjA3ywaHJK/BZ47moQ4YvdFhM=; b=UOWt5dWEwNFsu/hPtVvrSpaMTg
	VWJkfczMOCgw46b2K2ZJTHV363cpSFQctgiVINctN4gql10/LxqLfa9nd/tyYLTOhvgHcBme/W8A8
	/J+xm1b7CqQJbDLtXjiSQVVdWhOJmD6QTqdfh9OlemNyjHS1Ehc6vhXA2TLCvcp1TWGI=;
Received: from [79.28.115.6] (port=60005 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <francesco@valla.it>)
	id 1xb07r-000000003zs-1a6s;
	Tue, 08 Dec 2026 18:41:19 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/3] arm64: dts: freescale: imx93-11x11-frdm-common:
 Enable I2C level shifter
From: Francesco Valla <francesco@valla.it>
To: Freimut Diener <f.diener@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>, 
 Francesco Valla <francesco@valla.it>, devicetree@vger.kernel.org, 
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Marco Felsch <m.felsch@pengutronix.de>
In-Reply-To: <20261208-imx93-frdm-fixes-v3-1-5e42fe477166@pengutronix.de>
References: <20261208-imx93-frdm-fixes-v3-0-5e42fe477166@pengutronix.de>
 <20261208-imx93-frdm-fixes-v3-1-5e42fe477166@pengutronix.de>
Date: Tue, 08 Dec 2026 19:41:04 +0100
Message-Id: <179675526494.223001.11882690463236409236.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=465; i=francesco@valla.it;
 h=from:subject:message-id; bh=U0lU+UQhIKtDq/hVFdLMkOoak/Vv2VfqMNP7vtgtT/4=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNkS/r7yyg53NypJaTlvEvC+fO7z7+NnX+tZKCitzslfq
 /9EiWlLRykLgxgXg6yYIkvIuhv39sw1/5a2gfERzBxWJpAhDFycAjCRW0EM/4vijdf5HHFY4+Az
 OYxj9kwV+Vf7TBffVVt3OjNdYlGLzlRGhkMG15clNjOH3FxyKl4/NiAn+c2Sq59+qaw17srdd1K
 AkQMA
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: 780d0abe0d0390e438cdcdf0ee86b650
X-AntiAbuse: ID - 780d0abe0d0390e438cdcdf0ee86b650
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xb07v-0000000CtnS-30fd-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-dx93.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_104134_986153_DA9EF8F4 
X-CRM114-Status: UNSURE (   4.43  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Without the PMIC's I2C level translator enabled, probing the GPIO
> expander fails with input/output error:
> 
>        pca953x 0-0020: failed writing register: -5
>        pca953x 0-0020: probe with driver pca953x failed with error -5
>

I assume you are booting using Barebox? I did not see this with U-Boot,
but there the board setup code manually enables the level shifter.

Your fix is indeed correct.

-- 
Francesco Valla <francesco@valla.it>

