Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B722F606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 11:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cetFLdle;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCuPRBD5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dVEUR7t/PGuU3qIPHElMGaRQCPoxdu88QTnmCllai6I=; b=cetFLdlegcyJbc
	2Y91Q/Sq9s8CnbcRplPRvHWEX+UPydw/3qKrnmyWlxiBQSTn24OyNLj7katCUn6rEtqsRqCCcUOGP
	t6HlkP/XJSR0UxjVaeCCATXnaz7zysbcvVlbsA1vuGrJI8+x0H0/pNXjmZo8M8QLNoTwckiHe67SB
	n9fe7bQAHS0kP0uwcHG7WIIv2RQ98t+FyG9ptaOQmuiot7G8i7Vshu++B6tzYiIGlFPmbYZyEoXxn
	bcrNYFgnugqckaenVJhUbFhWMUbubvbQNu9KWESpnQvi7FDHUkRCWIo2f087v/HWGABqv0JZISNAk
	BZcCoEVvd1iqNAFcfKkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRTW-000000009bk-3EZP;
	Fri, 04 Dec 2026 11:29:14 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRTA-000000009Ym-3GS6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 11:28:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3CDD741453;
	Fri,  4 Dec 2026 11:28:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1CC21F00A1F;
	Fri,  4 Dec 2026 11:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796383732;
	bh=dVEUR7t/PGuU3qIPHElMGaRQCPoxdu88QTnmCllai6I=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=SCuPRBD5BJuDEAwEkQzgHYgcABUzufISX11eX7r5zjl4fFLhfUmuOHnJ8XFRvtxcF
	 pXAH8Uj+d3wv9u+jOSB3qlVIDrEAE1PmMEf9ceNJBzPJlc5elICOXgncasPFFKFxgF
	 8mc+9KEPSMeThDxIsc84Le/oOX6WhYxND8wscgEbmUzF03iN6DXO/DW03hkEM9LnW3
	 vMqzxsE6x4fX7ry01LLKWUFzx1tKYUm9BvsaJQrNPwvncwAM5eZPOE/OyZ7J6kEh9V
	 oOBLFQluT+6uiWOvf9UlHaC4dQV4NrgNFeFSzXTnIZkYhUMvwwWnzSVKtwy6c5aj09
	 MNlBaGHaCnEsw==
Message-ID: <c3e216e5-025b-495a-b658-1704cb3e1821@kernel.org>
Date: Fri, 4 Dec 2026 12:28:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 0/3] dmaengine: remove redundant
 pm_runtime_dont_use_autosuspend() calls
From: Joshua Crofts <crofts@kernel.org>
To: Frank Li <Frank.li@oss.nxp.com>, Vinod Koul <vkoul@kernel.org>
Cc: Ludovic Desroches <ludovic.desroches@microchip.com>,
 Frank Li <Frank.Li@kernel.org>, linux-arm-kernel@lists.infradead.org,
 dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261030145901.1393-1-crofts@kernel.org>
 <auS_PrwhMwhc5BNk@SMW015318>
 <296b2280-f825-446b-b128-f37bc41f1eb3@kernel.org>
Content-Language: en-US
In-Reply-To: <296b2280-f825-446b-b128-f37bc41f1eb3@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23-Nov-26 12:02, Joshua Crofts wrote:
> On 30-Oct-26 17:01, Frank Li wrote:
>> On Fri, Oct 30, 2026 at 02:58:58PM +0000, Joshua Crofts wrote:
>>> [You don't often get email from crofts@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>>>
>>> Since commit d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()"),
>>> driver core is now responsible for undoing any
>>> pm_runtime_use_autosuspend() calls on driver exit.
>>>
>>> Remove the redundant function calls.
>>>
>>> Joshua Crofts (3):
>>>   dmaengine: at_xdmac: remove redundant
>>>     pm_runtime_dont_use_autosuspend() calls
>>>   dmaengine: qcom: remove redundant pm_runtime_dont_use_autosuspend()
>>>     calls
>>>   dmaengine: ti: remove redundant pm_runtime_dont_use_autosuspend()
>>>     calls
>> 
>> Reviewed-by: Frank Li <Frank.Li@nxp.com>
>> 
>>>
>>>  drivers/dma/at_xdmac.c     | 2 --
>>>  drivers/dma/qcom/bam_dma.c | 1 -
>>>  drivers/dma/ti/cppi41.c    | 5 +----
>>>  3 files changed, 1 insertion(+), 7 deletions(-)
>>>
>>>
>>> base-commit: d89e1d186ec9271bf78e62771779e9fc03bf0fc3
>>> --
>>> 2.47.3
>>>
> 

Hi Vinod, Frank,

Another gentle ping on this series! Is there anything else
required from me?

Thanks.

-- 
Kind regards,
Joshua Crofts

