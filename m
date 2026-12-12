Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3199E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 18:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x/JynAd4;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=Nq4SGy4U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bquZVgfYJHbUaiTSt4JU5DLQ2G60kwvuRimopHAqYag=; b=x/JynAd432elrT
	HC6TiJuqNyLny7Ql5V9vecCDeItLdT2uOjZ/DfiDuYevKWXoxdz2wWZz2i6i//V3sf96RUNLSLPwE
	tPFx0WUnbmQu+EftfJDS42pJSj4vZsO672Vt0NrBKUEv/GRvneS2Fr0otz4kI75ll9Iha4UCpaFDC
	tx0XbbEj4EwDLZiUnWI4WjIKQG/cMSDbi2pxIvc17nO/1TRojfXJEwNEEvQsbKexfnUufoeCDgZfJ
	z+aFIzIoY7zK+vt/+zzWYF0W21KIbTnol1X7ELqDRYQrqiKjXrNrEA+HXqS+n41NWSkxxK/BDU2tH
	ICV7ickxRTMqE9TcEcVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRXw-00000003OjT-2Uos;
	Sat, 12 Dec 2026 18:10:12 +0000
Received: from mx.nabladev.com ([178.251.229.89])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcRXt-00000003Oiz-3tVJ;
	Sat, 12 Dec 2026 18:10:11 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AE7CF102081;
	Sat, 12 Dec 2026 19:10:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797099003;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=bquZVgfYJHbUaiTSt4JU5DLQ2G60kwvuRimopHAqYag=;
	b=Nq4SGy4U1MGZa9KY8mMm/LsQowb0al6/VV6qKmosGL4D6UaOtKmINvodwRSTfdGsRAGfhg
	kkf/86mzD3qyimhwk/UpNqXQsnSRKcHzmGeNxEPUFQcKOqyvMxrSRALpauTILDAwkYuGL5
	DtlFsdCYkjY0OO/Jr+gDSjf/QjGZDIfIiqmF4pZZKF7v19bOvMQcHIpKL0H9Wq695tJkb9
	ie3xfamDITEnntg8gbpFbcmeveqzOj/1XOp2BWing8EdFZvduHAP5kk8A/o1trvU2vI4pf
	kAjX01yfWWDJs4iDTPtBUJrhP8ksAvV8zPhbDMTstda0eRYb0oB8GWRKQ5sPcQ==
Message-ID: <5748fea3-2cdb-4b3d-aab5-03f311dd4d0e@nabladev.com>
Date: Sat, 12 Dec 2026 17:13:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] phy: stm32: Add support for ST STM32MP25
 USB2-FEMTO PHY
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: linux-phy@lists.infradead.org, Pankaj Dev <pankaj.dev@st.com>,
 Rahul Kumar <rahul.kumar05@st.com>,
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
 Christian Bruel <christian.bruel@foss.st.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Patrice Chotard <patrice.chotard@foss.st.com>, Rob Herring
 <robh@kernel.org>, Rosen Penev <rosenp@gmail.com>,
 Vinod Koul <vkoul@kernel.org>, devicetree@vger.kernel.org,
 kernel@dh-electronics.com, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
References: <20260902141312.649406-2-marex@nabladev.com>
 <20261208095959.2627931-1-dario.binacchi@amarulasolutions.com>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <20261208095959.2627931-1-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_101010_120333_F3D8ABAA 
X-CRM114-Status: UNSURE (   7.14  )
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 10:59 AM, Dario Binacchi wrote:
> Tested on the STM32MP257F-EV1: USB host through usb2_phy1, EHCI and
> the onboard hub.
> 
> Tested-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> 
> Marek, patchwork (linux-phy) marks this series as "Changes
> Requested" and the only review in the thread is the Sashiko one.
> I can test a v6 on the EV1 if that helps.
I'll send a V6 shortly, which will be simply a rebase.

