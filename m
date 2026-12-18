Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD8D606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uPtoDwy1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=UCInTYdW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FsMLGl+brDCiPdklJ/9hEBXvZ8/+m9jee5h/LK7/LAI=; b=uPtoDwy18wPELqlGjDS4iS7Td0
	Ge+Q2eatD3gdXnNNGUHFtoldch5IMkRl5ewPARL6IRaXSOge/P5jpM5bR7x4Slgk7EUCys0tGcitC
	o/w2KId4zkzh4GUkyvZ+bOuW3n98A2xUHCR+KKOSoHQ2xViaGeKa0iRETHfvFpOi0vlnWpdwRO/+v
	qsBPQCLWoofaOHAvdXYE76pCbZtNFI8w+cWIKukNV1u3uhWiQXTa2XxmEoQgA9A/UAzAKjRwQRO/H
	y73dj4J12prhlRA8I7loB+tt1TIcH6YVxerevwGBapeXfpkXV2DiklktI9pdsiJGOMoo/pdJkosOG
	qJwPX1UA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTwC-00000001kIl-46SM;
	Fri, 18 Dec 2026 09:07:40 +0000
Received: from sender-of-o51.zoho.in ([103.117.158.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTw2-00000001kGh-3kbp;
	Fri, 18 Dec 2026 09:07:36 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797584802; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=D+0pML/vc8siSEtVjvnJcFI2NVDOYa6Vh6de8B9iCPJlfo+I7iUSfjtPbQKYtAB3qR1vrhwDw5wg25LEdsBUS81nhX7lrb2g6NZ284dvQ5uLJnVbs7j2+yuySz+6BRB4TsmZrOpsoz4V/9rMkPdBVFHVcDZTS5zQFmvCfit+zkw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797584802; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=FsMLGl+brDCiPdklJ/9hEBXvZ8/+m9jee5h/LK7/LAI=; 
	b=CkSkIxqzFZk+z1O5FPzqnYWJAF2X0s2p9lCTC7h+f/suVmgxQvj9qgfAeO1OGB5wIYEU1waMv7AA6oteXsAQGH/EmAFC5HbkzwQX5xU92uQhhiCbIlUxOExQzR+ZaNJWs+Uyml9MH6TrJ0fvuHGd19SH3R1ggjE1l3n/Ttq88Wg=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=UCInTYdWLfvTGqwrWkEnPKjuwg00yOsfOPSDz1gCgeP3505HDMIGfGYrhfrr1gsJNpEu2chiMaz3vHFs+yem/dT3c4+wTq2MMP8D8z+d69XEmWu644t0YhpdYvudWyVJ3iEKgBIyjTJepV2xvSbU7a2mt80qk2C7XSXZQIq3sC0=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=FsMLGl+brDCiPdklJ/9hEBXvZ8/+m9jee5h/LK7/LAI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797584799980805.0641447362975;
	Fri, 18 Dec 2026 14:36:39 +0530 (IST)
Date: Fri, 18 Dec 2026 09:06:30 +0000
From: Aditya Choudhury <mail@inferno0230.in>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 05/22] dt-bindings: arm-smmu: document the support on
 Camano
Message-ID: <ayT3loizQrS51hjE@inferno0230.in>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-5-05cf157bf454@inferno0230.in>
 <20261218-merciful-chinchilla-of-serenity-eda72a@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-merciful-chinchilla-of-serenity-eda72a@quoll>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.557.5
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_010731_443486_F18357CC 
X-CRM114-Status: GOOD (  10.06  )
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 09:44:20AM +0100, Krzysztof Kozlowski wrote:
> On Mon, Dec 14, 2026 at 11:06:23AM +0000, Aditya Choudhury wrote:
> > Add compatible for smmu representing support on the Camano SoCa
> 
> Which SMMU?
> 
The APPS SMMU (MMU-500). I'll add it in the commit message in v3.

> Best regards,
> Krzysztof
>
Best regards,
Aditya Choudhury

