Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2EF8606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WtLHKRk7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DF+PoyhC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=tfBKjp8ZAAwecsxsDGNm6so8Z6MjBz5nVWCHRb/dXTM=; b=WtLHKRk7SUdKtv
	TGM8qYTZECgmZiJobyBKEIgHF0EMTyyvDvNVI7zoEzTKhd4gVMSKFi9K268JAkMxH8vx8PPIdgxGN
	tczlQRo47imA3rV+EuXN8UxhB8zSZ+xcota3QgFPG6x3f1/AKLuU01esKwgK34325H1SKuNM8M+F7
	T18Dq7NCzkdI1l+VfFmtfgnvyMKSpNjP/k8xqWxQ+4diEM0PcfmxRqthi+29/32fPtjow8a9FIcrT
	HpGaK7atgfvU8JGYRFGMs935BJvr3VOfl00npJ45KweyBjACBPaQ5Eti+Jq+R2IOsVraR+B32JMxd
	ytIQ21NxccAvAWcFOtiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdg73-0000000CKHt-0U1C;
	Wed, 16 Dec 2026 03:55:33 +0000
Received: from mail-oo2-x08.google.com ([2607:f8b0:4864:31::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdg70-0000000CKGv-2PaV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:55:31 +0000
Received: by mail-oo2-x08.google.com with SMTP id 46e09a7af769-860f8b7b943so609079a34.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393329; x=1797998129; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tfBKjp8ZAAwecsxsDGNm6so8Z6MjBz5nVWCHRb/dXTM=;
        b=DF+PoyhCuHrAWYQB1ZoxWkldDVGM3FRJj4nNEKN6YQrhPRZ0MFznnSoVYwUnisvxZ8
         +JXSh231FaFOEVOL1aiFbvE4h8GztEZE/Rsopx9k5kEC3ODsafsJVSV5W8YGsDfq94/R
         HRdwN9cLmiJqLhNq04VIFM8dGu9HqPR8s4Sd+hSz7TqOYYJkOA6/q3QpmN5gcsERAEez
         V3U/QRoiIhxfJUD0QMyqTz1TvzkalbhPHOVkodYVON+6T20am/CrzMyeVxgLZsxAyO9S
         w+TvI4cdjM6z78alcUewvys3RlcBYtrnIMYvvlo1UyZ56ziDNxFjdcCpcC3/YRQ3nHP9
         ljlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393329; x=1797998129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tfBKjp8ZAAwecsxsDGNm6so8Z6MjBz5nVWCHRb/dXTM=;
        b=I7QjxUYBO5t47/iMJNDdqDTY4Z7NSCEhGPIzJwImwkWwv45vLDrNwxdMUY8cSravIf
         IXL/pz36LPv6H475TnWimVq4DxxtlwKudoDkv/sLmG/zbEEwkcwVa6mkzWWWqCLODJmi
         YehXDGrCM9XQ/4R+eXxHmll53lNaCvZw0vMLKkrQ0bODDUXJOYZtrKE0q1i6fEBoxZoQ
         LzpBtQ8KuY5GGqX0Nq4ExyH9QccMfCHpykVQzyvvu+Uw0Ei5AN07m+yTZiIPi99VoOTk
         mnoRXigNYfvTVGG4lzOsXlPc7eYDGY8E/wk87R7V49QTYvmIH2RprD5N+edPHx6KlcD6
         NlIw==
X-Forwarded-Encrypted: i=1; AL+hErGW/+JQ6Ke4l+I3Qlb+1negTFrKo9PBwehsxHhP4IbhU5lbMk29TMkwOKe/KWxgfgpqaD3MZ4ZXCl7RSekITyQ5@lists.infradead.org
X-Gm-Message-State: AB4q+uF+ggfiTtBzIdbuAjvV3Ojtc1vvHTKJx5Qi1b6AXYK1Y9vYLElR
	SjKVL1AM1l7KKvZ2e4tZ3nYZ4OfeyTpCSFxoOXQ7FEWHGftRpIf7wEX3
X-Gm-Gg: AZFdTZdfB1Fq5kXRI2QIPRKI4Nj6EE7T0lBY227caeG3vs5rSnUutadTmXmkolc7Z4D
	SM3hNMeeV8ky1Tj1PyFink4S53ZkMdkFR9ohx0puM2K2ERSP1YXL7Kp956n8YLxjx06ozwqeEgK
	gA+S5ScKPyV2Wo1SJ2R6K/uMk3oUU3XriEwIOdSBHmmVC94FJz6h6kVJwUr/VuuzQCVYs8V3ujU
	fxYIOqv2YmJ7r09PjYhhv+Wgihxaw/H05N1trVqJjyrRWIHGtACda5hvFHDpgaLq75d7eotZ8Mu
	C255ujR06s41SM+eke33LY/ODX+D+hkIGISNC/xVOUrP0sZ4p9RPmcrHBVofeT0ceXcTTaJZAFY
	aS0j6O1oxOTA8FQBtZ8Tq/gnx7ScLcjCYQ7flzA2HndWvohMEh9+7ydyzs2PYEGO8QVFZYNQpos
	nZ4um4nFzW+5vl/XBvdF1u+rEZP5AaddFLYF+SdG4AX6BmyV5d5qhH7GIMKRiJhqdrnnpI636lq
	duBmt2eBIFKjRNko2uEWiNNJPLF60Y6dIXI07I++mlDq00cv5RW2czr0ERtM4vKxyyHZX55g3lV
	5teKs+ePSIR9p2+AG1s9Z7qdlmITY8ffr2O67feiTq8WewCZue53eTkgFtAwQbHAIZI=
X-Received: by 2002:a05:6820:2010:b0:71a:f390:ae61 with SMTP id 006d021491bc7-71f6e3fc777mr1153396eaf.86.1797393328998;
        Tue, 15 Dec 2026 19:55:28 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::d500? ([2600:8804:5716:d800::d500])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-7214e2407d5sm94118eaf.13.2026.12.15.19.55.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 19:55:27 -0800 (PST)
Message-ID: <1be03ce9-7e11-4293-a5e7-88bef43812b7@gmail.com>
Date: Tue, 15 Dec 2026 21:55:25 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND] usb: mtu3: keep interrupts disabled in gadget
 completion callbacks
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@kernel.org
References: <20261130-usb-mtu3-callbacks-irqs-off-v1-1-b3180defb60c@gmail.com>
 <449e050f-4dab-4403-b507-f20514863b26@rowland.harvard.edu>
 <8c827a28-e424-4a32-8c16-e8389c5c69ce@gmail.com>
 <4d821b60-cc59-4a17-89fd-d9329c2b9384@rowland.harvard.edu>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <4d821b60-cc59-4a17-89fd-d9329c2b9384@rowland.harvard.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_195530_627020_89B28B43 
X-CRM114-Status: GOOD (  22.98  )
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alan, I got busy the last few weeks, so sorry for the late response.

On 12/2/26 12:49 PM, Alan Stern wrote:
> On Tue, Dec 01, 2026 at 10:44:31PM -0600, Ryan Brue wrote:
>>    WARNING: kernel/softirq.c:430 at __local_bh_enable_ip+0x17c/0x188
>>      netif_rx
>>      rx_complete [u_ether]
>>      usb_gadget_giveback_request
>>      mtu3_req_complete
>>      ...
>>      mtu3_irq
>>      irq_thread_fn
> I'm confused.  At the start of __local_bh_enable_ip() in 7.4-rc3 I see:
>
> 	WARN_ON_ONCE(in_hardirq());
>
> and preempt.h defines in_hardirq() as:
>
> #define in_hardirq()		(hardirq_count())
>
> So the warning shouldn't fire, since hardirq_count() is zero.  Am I
> looking at the wrong warning?

Yeah, wrong line, it's the one after it. On v7.4-rc7, it's 
kernel/softirq.c:453:

     lockdep_assert_irqs_enabled();

Sorry for the confusion. It only fires when lockdep is enabled.

> (Logically the behavior you describe is inconsistent.  There's nothing
> wrong with disabling interrupts while in process context, and there's
> nothing wrong with disabling BHs while in process context with
> interrupts disabled, but then enabling BHs again provokes a warning?
> Even though it's merely restoring the state we entered earlier with no
> indication of a problem?)

local_bh_enable() doesn't only restore the count. If a softirq was 
raised in the meantime it runs it right there, and netif_rx() in this 
case has just raised NET_RX. Softirq processing runs with interrupts 
enabled, with handle_softirqs() turning them on, so doing that inside 
the caller's spin_lock_irqsave() section would re-enable interrupts 
under it quietly. The assertion is there to catch that.

Disabling BH with interrupts off is fine, the problem is only at the enable.

> Would holding an otherwise unused spinlock around the netif_rx() call in
> rx_complete() avoid the __local_bh_enable_ip() warning?

I don't think so. spin_lock() only disables preemption. netif_rx() would 
still see softirq_count() == 0 and do its own BH disable/enable.

spin_lock_bh() would set the count, but spin_unlock_bh() would then hit 
the same local_bh_enable() with interrupts off.

> Yes, I agree some fix is needed.  It seems very odd that _all_ gadget
> completion handlers should be forced to run with BHs disabled merely
> because one particular gadget has this requirement.  There ought to be a
> way to do what we want without affecting other gadgets.  (The same goes
> for dwc3.)
>
> Alan Stern

Running iwth BHs disabled is what gadgets got before. mtu3 called its 
completions in hardirq context until 13118959cb1a, and a UDC with a 
primary handler still does, so no softirq can run until the handler 
returns. The threaded handler is what changed that, and the BH 
bracketing would only put it back, the same way the IRQ core does for 
force-threaded handlers and dwc3 does for its thread.

Making u_ether independent of this would mean netif_rx() out of the 
completion (work item, or NAPI), which would affect every UDC. I could 
look at that separately, but I think mtu3 should keep its completions 
where they were in the meantime.

Best regards,
Ryan Brue

