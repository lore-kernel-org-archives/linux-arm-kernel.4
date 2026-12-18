Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD80F606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 23:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kekwN2JX;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=d2me7DlR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Bct2Km7NayxxkL39rNnnPWdkMeAZ7oVIVb0rsJmJsvc=; b=kekwN2JXSyhdBB
	n37A5feLXkcVJ0ddO7NvrFkZhLdh+GxE0YJd7Jwmn+w7afmH+JCY49B09BkH7+Kumx8bZpWvD3gfN
	yomOuXDa2wq67XHo0G2zzXlgZ6cE5dkkMqBVLCml6DUYVpwnB6rii78898Fr8KsKr68dJ/8cAQOfb
	K+aLj95anCXzMyYOMCP7vK4V5K8GboqmiOPwGa/xZ+X6G0/1GuisEBKw59d73bd0Pwjm39YoBCtvp
	9u7xOIZt2jdvbE01vYPQTAivW60DxJKelsd0w1fw4ZuT0dvYbhdPowCPa/JsolAI9+rLAQroshRyQ
	Id4koLgNIKNTfPfvGtfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xehR3-00000003mgo-05Vx;
	Fri, 18 Dec 2026 23:32:25 +0000
Received: from mx.nabladev.com ([2a00:f820:417:0:178:251:229:89])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xehR0-00000003mgH-2a20
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 23:32:23 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9FEE311183C;
	Sat, 19 Dec 2026 00:32:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
	s=dkim; t=1797636730;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=Bct2Km7NayxxkL39rNnnPWdkMeAZ7oVIVb0rsJmJsvc=;
	b=d2me7DlRAu4PoF+85LysVXiz+S3sj4EfGCigiBB6qQe1gcGr1Zio3XJBbfwlT2o/ng+C8s
	PZL5ynxXc3dbvtM9Lk1pSbxEc2yPs30VlCig53vVJeB8XcYLd61GWn2YbNBPV8HwqEyGcx
	Va6jz1jRShOlixup+y0oEAUF6EVzMfOCegWaoWTzxiDwCO0B4494mOtD18sTy7of9DfVXc
	n+kkzt5ULEJU+5tJKCj84/1bhEouTVo3L5pNtLt5cpkWoe+uw/m9QYG7QmhRWHzTUdPucY
	fW7pQ/p88FiEDHWIsejfch6DATslkuAoiqI4s16rkjd3RDnkPWyWwWfZL2/Wtg==
Message-ID: <8861a176-1d27-47d7-8617-9ca4bb88e3a9@nabladev.com>
Date: Fri, 18 Dec 2026 10:31:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/1] dt-bindings: clock: imx5: add assigned-clock*
 properties
To: Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.li@oss.nxp.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Peng Fan <peng.fan@nxp.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 "open list:NXP i.MX CLOCK DRIVERS" <linux-clk@vger.kernel.org>,
 "open list:NXP i.MX CLOCK DRIVERS" <imx@lists.linux.dev>,
 "open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS"
 <devicetree@vger.kernel.org>,
 "moderated list:ARM/FREESCALE IMX / MXC / LAYERSCAPE ARM ARCHIT..."
 <linux-arm-kernel@lists.infradead.org>,
 open list <linux-kernel@vger.kernel.org>
References: <20260901193720.1066686-1-Frank.Li@oss.nxp.com>
 <20260902-wonderful-tangible-warthog-d927f3@quoll>
 <apmmRsFTqSIxvfi3@SMW015318>
 <CAOMZO5BZjMCGUyxxJ_jbV1Q+FR7MF7VepmxAixLCmszMcDH0-w@mail.gmail.com>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <CAOMZO5BZjMCGUyxxJ_jbV1Q+FR7MF7VepmxAixLCmszMcDH0-w@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_153222_904657_37454326 
X-CRM114-Status: GOOD (  13.31  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_12_24,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 1:19 AM, Fabio Estevam wrote:
> Hi Frank,
> 
> [Resurrecting this old thread, as the dtbs_check warning is still present]
> 
> On Thu, Sep 3, 2026 at 1:54 PM Frank Li <Frank.li@oss.nxp.com> wrote:
> 
>>>> Without explicit declarations this triggers a dtbs_check error:
>>>>    arch/arm/boot/dts/nxp/imx/imx53-m53menlo.dtb: ccm@53fd4000 (fsl,imx53-ccm): 'assigned-clock-parents', 'assigned-clock-rates', 'assigned-clocks' do not match any of the regexes: '^pinctrl-[0-9]+$'
>>>>
>>>> Assisted-by: Claude:claude-sonnet-4.6
>>>> Signed-off-by: Frank Li <Frank.Li@nxp.com>
>>>
>>> Then the DTS is wrong. If this device does not have a parent clock
>>> input, then assigning clock parents is wrong because it is either
>>> contradictory (you said no parents) or misplaced (clock consumer should
>>> set it).
>>
>> Make sense, CLKO may just use for debug to measure one of internal clock.
>>
>> The boards is too old, not sure if it is really used for some periphal.
> 
> I'm adding Marek, who has access to this board and knows the hardware details.

Right, and the CLKO output is feeding an CPLD, so it has to be 
configured here, since there is no actual consumer in the DT. The CPLD 
is simply attached to this clock output, and this clock must be 
configured and running all the time.

