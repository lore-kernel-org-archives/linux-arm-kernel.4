Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ABD6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sa2GRaBV;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=JBOSCdw2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AUwJot2oXOZ4ydL8g0mEI4NHgz97TkO9vgj/DuKZ0/w=; b=Sa2GRaBVt6PUfb
	5ET2gHqZliXXQNgOC4tl05jSUX7aF2EBvi3kNpVHWrewxcezW0gqiVSssef8MxR3PLN0Sq/Gnlxoa
	UsoxJhmdCL1TwAH2o8AORBcv9hYqvoLl8uJIBENljakEe5z3gmVygJ9K9g7HiV75e5zLDAsVwppKD
	3gOVwz5KSScHfDVQEdJJM47onQ8K3GGiP8lOx7uu7B0SoeI0diX+DQxqWomO3aHe1PiMCNiW7FrPs
	Ny0tmwYtwUcClbdKr6rE0tHaFbXOyGH2eOrMqNJNuvbE/Z/5vCj+fgGRNY3wGiHPITYp77MtKWTFI
	LVyv6Pdu7uyACRZcyEhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCPT-00000008oiP-3ilv;
	Mon, 14 Dec 2026 20:12:35 +0000
Received: from mx.nabladev.com ([178.251.229.89])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCPR-00000008ohc-1l4M;
	Mon, 14 Dec 2026 20:12:34 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 97F5A10215E;
	Mon, 14 Dec 2026 21:12:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797279142;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=AUwJot2oXOZ4ydL8g0mEI4NHgz97TkO9vgj/DuKZ0/w=;
	b=JBOSCdw2EzRmUC1Fgeolm1902XyfpgK/gubzmpKGLzKzsm5p3Rp5TGPm9VEKFsiinM4FIp
	UQCw1hma7p/Qupd/yGYJ6jXgLDkjB0m8G6Ak69Yxmwmu/rAtw37xahFQni1PcBCJyRih08
	Z7W8rSZt943bkt7C1sZqY41Sq6V29hgzX+eSK7ELfD1e8b8MKn02UvZGG6pJBObSZrIEFl
	RhlsIyxLGnofZ2qKzOLUwiATQMLlIR/hjhhyJRCWRfY2thRi2zJf4VpUOXrL/V8a75ib1j
	XqppfUW5uk3f0HD/qeMw0AMUDCI2e+Ya9LEyHjxqJPOUK5UHjmFQkEa8KTcnWg==
Message-ID: <bcfc94f1-e59a-44d6-be56-ec953382d997@nabladev.com>
Date: Mon, 14 Dec 2026 21:12:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6] phy: stm32: Add support for ST STM32MP25 USB2-FEMTO
 PHY
To: Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
 linux-phy@lists.infradead.org
Cc: Pankaj Dev <pankaj.dev@st.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Rahul Kumar <rahul.kumar05@st.com>,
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
References: <20261212180851.160666-1-marex@nabladev.com>
 <456ec576-0322-4e4a-b9b7-c92c873275a2@foss.st.com>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <456ec576-0322-4e4a-b9b7-c92c873275a2@foss.st.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_121233_690524_F19D4880 
X-CRM114-Status: GOOD (  10.84  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 6:52 PM, Fabrice Gasnier wrote:

Hello Fabrice,

>> +static int stm32_usb2phy_set_mode(struct phy *phy, enum phy_mode mode, int submode)
>> +{
>> +	struct stm32_usb2phy *phy_dev = phy_get_drvdata(phy);
>> +	u32 mask = SYSCFG_USB2PHY2CR_USB2PHY2CMN |
>> +		   SYSCFG_USB2PHY2CR_VBUSVALID |
>> +		   SYSCFG_USB2PHY2CR_VBUSVLDEXT;
>> +	u32 val = 0;
>> +	int ret;
>> +
>> +	if (mode == PHY_MODE_USB_HOST) {
>> +		if (submode != USB_ROLE_NONE)
>> +			val = SYSCFG_USB2PHY2CR_VBUSVALID;
>> +	} else if (mode == PHY_MODE_USB_DEVICE) {
>> +		val = SYSCFG_USB2PHY2CR_USB2PHY2CMN |
>> +		      SYSCFG_USB2PHY2CR_VBUSVLDEXTSEL;
>> +		if (submode != USB_ROLE_NONE)
>> +			val |= SYSCFG_USB2PHY2CR_VBUSVLDEXT;
>> +		mask |= SYSCFG_USB2PHY2CR_VBUSVLDEXTSEL;
>> +	} else {
>> +		return -EINVAL;
>> +	}
>> +
> 
> Hi Marek,
> 
> I've seen some sashiko findings (as Dario I think). I'm not sure if Vinod is expecting them to be
> fixed ?

I have seen the wall of generated text, I didn't have the willpower to 
read any of it, maybe next week.

-- 
Best regards,
Marek Vasut

