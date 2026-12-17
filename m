Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A03606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 09:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HvgmJMgT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E/gWsRLG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=diCSJLjckNQr7kuJJiBZf8Y+OBlv5Eu1GSxOejORq0U=; b=HvgmJMgTwvll0C
	I7FFt+qq24XSOJ7ZKiZVcDUCtpiOMEapkhmYquMT2LZOCFvaLR0rok2XPzmBSr+Bgm8pE1dJCiDVc
	BYf/hShT9jWMiX8ZEyJMMTVlfpbN6U8FbHpw7xZGEDNGuwNJhr90Se+1/70Npyz0ocSr1+6copxRj
	gv7M+292detdLtTwzcK56/FJySHTMouaiH9LrudY+2eUgwAtWY9POaBYoTwl+pveT0oiRJo3fpoRc
	H1KIsCtjxA1oF7/pBJurHCovW4NMPB8bDvnrJBp+6/le7PYdW3taxQbScfdPgHgy+zdIhSmSDg1SF
	3JT5sbq7pAOxd/ZDfGpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe83F-0000000GGQr-2Vft;
	Thu, 17 Dec 2026 09:45:31 +0000
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe838-0000000GGQJ-24FE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 09:45:26 +0000
Received: by mail-pg1-x52e.google.com with SMTP id 41be03b00d2f7-ce1b586179dso325303a12.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 01:45:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500721; x=1798105521; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=diCSJLjckNQr7kuJJiBZf8Y+OBlv5Eu1GSxOejORq0U=;
        b=E/gWsRLGQaSEuGg7FEzmESImdVcVJzLHdE8LDqhfWFykd5BR13xEe3EwFuuhv59AIZ
         XD4ST9VUY7/64M5weFHJTcvBOlGtetmkwBbt+vp0IRwVh30XCF9eRFylOfmMTMc+ojDG
         DG9u28gO+P6YfLYKz7QWHtaYuOkZdyOlo48KmI8BL1xP6o5bjSKBBMsYDbUAaihBPx7j
         G/NbvMPnHQ+McJxWr2qRYfOmOklUSu1KOQ4VEHecef2yT1CqTrUFY3/rjI7IY9jcTmnb
         OUq9j1kMgyWAsHKpIBLZMawV6SAVIVbCggKhR3uKmpuYc/7qMc93rw0HsARSNoFF8vzA
         I3bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500721; x=1798105521;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=diCSJLjckNQr7kuJJiBZf8Y+OBlv5Eu1GSxOejORq0U=;
        b=FN6laEcSHVxQbFzbQK8dHIFbSA2zXm4/+Y92AHcEv254EtbZsrbJxmGlynJxTfjUz3
         RF0J6vfAdqXmL9y1cVP1Qjig2s1O+Zr3eGMMILkh9TVWlFbjQ20RzcxJ0TFIsKOsYnok
         H3kG0yiSwMOvfZOHhl1xSswRXe47MKWSPcyhfVp08qCoHaJRq5YjdIDUpFxa5M0aPPbp
         09EvoHq/P3S1GFBVaKUbG1pJLWDMWW2i53GuevU26JDPeqmOjedX9H3408mRvDY+jFV1
         pWzRvr0NoJfYkAn/8XT46VYGKrGQmd0Es90oD6O/aIRqwvvwoBr17V3DHVA68t1Ex0QA
         dZ5g==
X-Forwarded-Encrypted: i=1; AL+hErHIJxiiZnq7sH3QRJdKSD/A2WCkS+A82mMbMBJIBYDhYZHKgb5NPNJGkRlijuD9YLzu+vv28dJMmzAW/csOrOQj@lists.infradead.org
X-Gm-Message-State: AB4q+uHGdRi4AJ5DgUvlF+VsAxpEkpC4i3fPAc1o9wvZRUL3v/XKOVgk
	wlBqTf3Hnlk0eSMSAGDyMmIrl9x9ARjtoIvKGKJLIZBsUOBCV9Ne9k3t
X-Gm-Gg: AZFdTZclrLSSN4gv88Yd8CzMwoZ6ePaai/V6vW45sILTXiPQ++Nyffo8ZAfd9fwUFWI
	Q+HrBNlR0PSLDojOlzUwhdE5T6rDwSpp0UH399I6CA8+lktz60DK64areky1+3qO43uh7rpP2hg
	qiYTI01iINIkSfG/B/paDxBAMAqxgbZ6lCHTAa/VBSQP76lucxBFTcoZy0yzmv7+g3Rz3/CgkqJ
	rjsd71QS/5DJdtEFfMw3WZT1p+ucpMELcK+k9P11D8aAMZ1oIb8vt6P0ILVH6dgZReaYloHin6J
	Cn7J095okVTmLC30D7WZ4FL6yZmuAeQEOCbPIMxxFvDraOBw/+5IexWyWR6acwKYRCxMHZW2I3H
	vGrc+BQLzmA74zw7hUGD/ESEw+BdOAFSPKsd9Ldz7pFzU0Zhf0gL6fPQhxhmM0SyMogqPl+ypPr
	dedkIKeKVUifQwoSSc27rvGbHjiobMBjpNUOlA9hFW/Ruo9QOB2zNCYBo+91v+oNq+R0tG7tHDM
	fbvMFNdBh/BeRbrl41+Le4MZ+X27DD4fu2GWutxWcG37dFTJ1GdRkdanGbV8wQhfbw3YBtibN3A
	aLk965eZw2TteZOJNXw7JCw97stfjI8Ry4/gEgCWUA+Uy51N79PnvAjpjBsaUPDe525CzJ4cVkT
	FmZC9A9jgAbgE26/rh1mW02IoKiJxjUKR0St56E8ELC31wQ==
X-Received: by 2002:a17:90b:4a87:b0:3b9:5105:634c with SMTP id 98e67ed59e1d1-3b970179edbmr699396a91.28.1797500721371;
        Thu, 17 Dec 2026 01:45:21 -0800 (PST)
Received: from ?IPV6:2001:fb1:d9:ff42:b9fb:663b:514f:bfcf? ([2001:fb1:d9:ff42:b9fb:663b:514f:bfcf])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm15499506a91.13.2026.12.17.01.45.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:45:20 -0800 (PST)
Message-ID: <f625f0f1-2d3c-4340-b4e4-4ca9dbefe860@gmail.com>
Date: Thu, 17 Dec 2026 16:45:15 +0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] crypto: sun8i-ce - add hmac(sha1) and hmac(sha256)
 support on H6/H616
To: Eric Biggers <ebiggers@kernel.org>
Cc: Corentin Labbe <clabbe.montjoie@gmail.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, linux-crypto@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261216-hmac-v1-0-c8228105579b@gmail.com>
 <20261216195526.GD2008@quark>
 <d0a18e6a-f10a-442b-bf4f-fafd40d7e146@gmail.com>
 <20261217090627.GA166480@sol>
Content-Language: en-US
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
In-Reply-To: <20261217090627.GA166480@sol>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_014524_036857_7A0FD5D4 
X-CRM114-Status: GOOD (  29.69  )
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

On 17/12/2569 BE 16:06, Eric Biggers wrote:
> On Thu, Dec 17, 2026 at 03:15:25PM +0700, Woradorn Laodhanadhaworn wrote:
>> On 17/12/2569 BE 02:55, Eric Biggers wrote:
>>> On Wed, Dec 16, 2026 at 06:34:24PM +0700, Woradorn Laodhanadhaworn wrote:
>>>> This series enables hardware-accelerated hmac(sha1) and hmac(sha256) on
>>>> Allwinner H6/H616 in the sun8i-ce Crypto Engine driver.
>>>
>>> Has this been tested with any specific kernel feature, with benchmark
>>> results showing that it actually improves performance over the existing
>>> optimized CPU-based code?  In almost every case this style of offload
>>> driver has actually turned out to be slower, sometimes by a lot.
>>>
>>> Also note that SHA-1 is very outdated and rarely used anymore.
>>>
>>> - Eric
>>
>> Thank you for the review and feedback.
>>
>> I ran tcrypt (mode=400, klen=20/64/80) on H618 to compare 
>> hmac-sha1-sun8i-ce against hmac-sha1-lib and 
>> hmac-sha256-sun8i-ce against hmac-sha256-lib,
>> and as you expected, the hardware offload driver is slower across all
>> tested sizes.
>>
>> I also ran tcrypt (mode=400) to compare hashes offload driver that already 
>> exist on sun8i-ce against CPU-based lib, sha*-sun8i-ce against sha*-lib, 
>> and as expected, the offload driver can't outperform CPU-based.
>>
>> Given that, I'm curious about the longer term direction. Are we actively
>> trying to phase out this style of offload driver when it can't outperform
>> CPU-based code, and how should contributors think about existing hardware
>> crypto engine like sun8i-ce going forward?
> 
> Most of them are actively harmful if used (slow, buggy, etc.) and should
> just be deleted.  A lot of in-kernel code already opt outs of using
> them.  Some of them are never used anyway, even if enabled, due to their
> low cra_priority values, incompatible flags, or other reasons.
> 
> It's always been a bit of a mystery why so many drivers/crypto/ patches
> get sent (and then accepted) without a technical justification showing a
> benefit to an in-kernel user.
> 
> Perhaps you could elaborate on what led you to send these patches,
> including with a false claim that the new algorithms are "accelerated",
> despite them actually being slower than the pre-existing library code?
> Was it just the lack of benchmarking, or some other reason?
> 

Thank you for the reply and for pointing back to submitting-patches.rst.

My intent was that I saw HMAC-SHA1 and HMAC-SHA256 support in the hardware
user manual, noticed it wasn't implemented in sun8i-ce yet, and wanted to
fill that gap. I didn't benchmark against CPU *-lib upfront. I just 
assumed hardware support would be worth enabling, so I shouldn't have 
called it accelerated.

Best regards,
Woradorn


> It's probably time to add something to Documentation/ to steer people in
> the right direction regarding drivers/crypto/.
> 
> It should not even be necessary though.  I mean, "Describe your changes"
> in submitting-patches.rst already covers it:
> 
>     "... there must be an underlying problem that motivated you to do
>     this work.  Convince the reviewer that there is a problem worth
>     fixing and that it makes sense for them to read past the first
>     paragraph."
> 
>     "Describe user-visible impact."
> 
>     "Quantify optimizations and trade-offs.  If you claim improvements
>     in performance, memory consumption, stack footprint, or binary size,
>     include numbers that back them up.  But also describe non-obvious
>     costs."
> 
>     "When you submit or resubmit a patch or patch series, include the
>     complete patch description and justification for it."
> 
> Anything without that should not be accepted in the first place.
> 
> But clearly some extra explicit guidance/policy is needed here.
> 
> - Eric


