Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FC1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 07:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s6pnTlZj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZgrI9D2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:References:Cc:To:From:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1t5rmwEBcbrVrW31IZyRE3SuLfov22fpj18sAgenOoE=; b=s6pnTlZjWkjQHy
	dJbyZ87MfMMV7v08XWM+oJKKt7uZ11wzKbqihhWCVw1vbm5Mly8YI4egc/08Pcivukat3B0bylBFg
	QYOJPyZyzWxg+vHZfOc2IR9dnqrGdflvZ9cNhFC2LZsh+Z8sY4R6JS9/VOsM8Cs0egy3pS87c+u8E
	79s1qS6Wbl2+3APpWdMgjhSdKZfnFDNoqfGm87VSrRvl56YatBpAqJa3xEAAXP6zdzjrxZFwtDahE
	l/VyZ50lZFRs3nfHly+ST0PW/pl6L8jkF4JZYWnzEXekIC8u8XeLYggCc7dz5wq0DuqmJPKQq4CYr
	cVsB4rtFm2hdvnn8FaYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xful5-0000000A0fj-2d29;
	Tue, 22 Dec 2026 07:58:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xful4-0000000A0fX-44nW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 07:58:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B7A4E42F15;
	Tue, 22 Dec 2026 07:58:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 780C31F000D9;
	Tue, 22 Dec 2026 07:58:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926286;
	bh=1t5rmwEBcbrVrW31IZyRE3SuLfov22fpj18sAgenOoE=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=SZgrI9D27bT4iR1TZMyi3nJc+HF0trJw0hgrGiEENg0S7R2fd4712pADir1XbueAw
	 gXiRYOC0J5oUoVwG0m0CM842pdBRt/x8GShsr6jtQ3pqt+KPZLc04rToiBbjaLcnNj
	 LiUEP/DXoWurlg5K9h0KcZM5DMyFGS2KR4vqJ8U8oVKgoNWQGtwTCFEWAyhDK+pyMT
	 zRpe2xrxiCL3h/vkaXtoXABLCaIHLV3C+F1LrN1SZ6xi04wfO/JDWOds+JSbpPjHlP
	 pR22BSKQM1TZahQ87gnVkSJT4YVpbBgdau4ejnAH/jtLn3nEc3MGOyOMC6/9yTglbj
	 ybiAVdhaNayNg==
Message-ID: <c6c9a947-9190-4299-b11f-0dd00bc3ef79@kernel.org>
Date: Tue, 22 Dec 2026 16:58:00 +0900
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] ata: ahci_st: Resume host if asserting power-down
 fails during suspend
From: Damien Le Moal <dlemoal@kernel.org>
To: Lee Jones <lee@kernel.org>, Patrice Chotard
 <patrice.chotard@foss.st.com>, Niklas Cassel <cassel@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Francesco Virlinzi <francesco.virlinzi@st.com>,
 Alexandre Torgue <alexandre.torgue@st.com>, Tejun Heo <tj@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-ide@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261216155845.2474435-1-lee@kernel.org>
 <5466e918-70d5-4247-b95c-3272e3823dc3@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <5466e918-70d5-4247-b95c-3272e3823dc3@kernel.org>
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 16:57, Damien Le Moal wrote:
> On 12/17/26 00:58, Lee Jones wrote:
>> In st_ahci_suspend(), if st_ahci_assert_pwrdwn() fails after
>> ahci_platform_suspend_host() succeeds, the error is returned without
>> deasserting the power-down reset control or resuming the host.  Because
>> syscfg_reset_program_hw() writes the power-down bit before polling the
>> acknowledge bit and does not clear it on timeout, resuming the host
>> without deasserting drv_data->pwr would leave the controller powered
>> down and unusable.
>>
>> Deassert drv_data->pwr before returning when st_ahci_assert_pwrdwn()
>> fails.  If deassertion succeeds, reconfigure the OOB register (as
>> st_ahci_resume() does) and call ahci_platform_resume_host(); if
>> deassertion fails, log the error and return without accessing MMIO on
>> a powered-down controller.
>>
>> Fixes: 761a8c2765df ("ahci: st: Invoke AHCI Platform Suspend/Resume")
>> Closes: https://sashiko.dev/#/bug/linux-56256f75-315b-4a3b-a3e8-41382524c28d
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Lee Jones <lee@kernel.org>
> 
> Applied to for-7.5-fixes. Thanks!

My bad. I replied to the wrong email. This one is not applied yet.

-- 
Damien Le Moal
Western Digital Research

