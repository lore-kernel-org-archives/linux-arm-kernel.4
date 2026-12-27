Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60021606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 18:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4fpoA7d7;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EH3W+NXk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hN8ErHFAXSa7f28mrS1xmngrY1gNdA7LhWDPPbnL16k=; b=4fpoA7d7q75qP3M1Ns781IDDON
	A8T1mhruZ/72XGuPqx9lczfykmobq6a83dTTPbrHmCD8+FAmXHniI/xYCINvDYEfKimjx+Fv91GDN
	63RIu+TgZPNcaUEbnIW5LUT10AfC42YGfrgeKOtjVya6S9sDPyFFtcqkxCESNP7clVaeq4eCOLAu8
	MY2JW8t5FfZYMYVY6wTDGxum8M/TVLly+jThYOrxaHZpkM7rBSoRCQsOFhnloxMH67bAHRL2kbIGI
	LEW2VXTLLxBPwNk7qoMS2gcNAg6o8yzXWCwjiZnNir+enMqfxqE7BKqgmo2jM/s1VdRs8FLtyxEKO
	yL/7XBcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsv3-00000001CpA-3ROY;
	Sun, 27 Dec 2026 18:24:33 +0000
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhsv1-00000001Coq-1pZF
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 18:24:32 +0000
Received: by mail-qt1-x832.google.com with SMTP id d75a77b69052e-560a49573dfso23901311cf.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 27 Dec 2026 10:24:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798395870; cv=none;
        d=google.com; s=arc-20260327;
        b=itTx2fkvl/G4aTT0eYviygzi1q1DuR/OByPQXjwDl8QuJbMOuI9o20aYUumuYnkesP
         jbyOQPoTMfdcaUktlSrshWAMOiw1MzOLyEsRaGkS+/IkyFLjXJwcSEnnn08DqdX3BaFF
         ytetTEa1zWiEcMGj0Pl4u0/1pHLY4eBNYT0lMZS3eIUiwuUlMUQC6nA2k7YOoFRzBfY9
         KQI4h+UZ6BcKYBBJFKWATe/HRNX9aCbT2MFHXcd0Om3tnzx47wonzdme29L2g7O/DWh4
         1IaWGnYIdshlX6he+tBlIDO4Fohk54qQLI4q9z0K+t82xkxt+LWBC1B0AEEuLWfTLD5i
         MigA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hN8ErHFAXSa7f28mrS1xmngrY1gNdA7LhWDPPbnL16k=;
        fh=EXJG5NpCvDBlrqGHreQZpCCqdx3Qro/q9gaZTYcz6VA=;
        b=ZyVNuRzI9NdhV3tfSWR1uUTL8eDjPY5rMR7sMjeogpTrMe9dIB9V4z9j6Df/IRnxyT
         3O1FpHOcCpyrxcDYtC5C1NNScrCRvGOGVEXE33ycDqs6DCpV9tGgwax8XQAYDOuJhhYE
         cgKh7FZlPFjB3r7XymsMU2OvF5WFciVSHWKlfyKqkdKEQvgyLShmADozseDOQPjK4aHR
         yFIwpHPoqpo0wdXONDt8u0YakD0bi8YzkO++/5BIM+WJ6GQj6WHuwVxKUllhqKo6w4S8
         piTMyEfR9PursJLYrzxzvdg7iG55glxudH/P37ZrslTX+G56dL1LDPBxNyxxxy5uXZXV
         +Y1Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798395870; x=1799000670; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hN8ErHFAXSa7f28mrS1xmngrY1gNdA7LhWDPPbnL16k=;
        b=EH3W+NXkQsIxQx6n/BDvBVYCZ0bvNlGKzSl/IRRLhUqAVdqerHHgL1WXRkZvwb//nP
         WysZ3Lzb2nyBPZXDuRR8ybTD3kfeVZrtlsTL4ynzrY0384+2NwFBNtpZe8MGicfiqdXW
         C4MSTT2YCXBb5y159pL855A8Dwqd2sEX48F8Lp5fsIU/GBahqYJ+XOcQpJalI8IFhc1f
         bILe8TChFN68c4FUNhjLKes/R/vS4hCfqOAgZOWG50/rKsw5WfYcHyoUffR/a3h2RpbM
         vIu5lB55oi5UPYaleNTffm85ZqH1tEAwsz0s9sp7xBydbSN5C1yttB/25kUn3V5XbrGc
         vWmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395870; x=1799000670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hN8ErHFAXSa7f28mrS1xmngrY1gNdA7LhWDPPbnL16k=;
        b=of7iUPqvmI9TtTh9/rqgoZTxFcb5I8isfJ+Ns67P41J/0tNHAdnqXbi/Ai8NqpcHON
         wBLXRjpsYmddN6+taRX2LLz3O7uUJvIdq8fMZocSWWgX+EMMJgFr00Ya7TSKAlAU4Mp+
         Tlo73vJgw4FRuWjY1uiaCl9/m57YkVlq0V9/c4AsjQadVIDzKz8DWAkwG1+gBeTOE5Mt
         yNfA/oQgTs0HkAgOPECAK+da0Ynaaoujw00tqLlS6c15uqo8XSMhhjAuM4pl7dqenWPY
         ekZQDjz/I68wJNN03s6rD8jstCS5Sg5CsL+0ZAsA/6gAfuwnc2sgC0EM66qnfRUPE4yV
         ehuQ==
X-Forwarded-Encrypted: i=1; AL+hErEQwfM9qA/ZioKDZz2LWt5BvfYm5gF3NilZnormJJgW40upXn2l6H/yA47Bss0zev/t7N9vLONnqowgluXEsOW5@lists.infradead.org
X-Gm-Message-State: AB4q+uFu+SECbT40VeE17auy5tfmY0/T5eHoV9Vrs3a6/1oAGMlf/u7C
	kyFe6DReirOa1WQ4nKpSBD+7Nv0DcL8XqGknnSSQgb7g22FNEikAjsqfqvT1SeShUgLLLdIBypY
	XEtLQ/ovh3OhAX0T2oPQSVdGwN95N0eg=
X-Gm-Gg: AZFdTZc0W2hZZ1KpJiBADA3xEgRDCDNBlD3c1f0rKetrAdoWo+vMj6MsdGwCWc1Wfl0
	s+uv21Wab8repR3H6OuZJH/p6E/OLl+ogT3cBcxSgDLzhtNzdk50LhjS8GJa+GmKqPU/zeZVGuT
	5jzbpCKjr8NVST8kumkrC113z1cJEd14Ng8BKQ7fm8mtKvZASeqOxK/H2N6Zv6BFHoZoLXxGv4D
	Qwk5VMH40zWRijfboGzH2+7N7vs4fxx1P7wgaLM1FGJ8oEKyTXjfam5xMYSiulMEiD+vnQoeq4x
	RAnJqI+jXuxf0ZGs26cLk9p0avX+pvmMT0Fkx8X7rBk574yPJptY7BC9hrO4QAf8BOqQ5JG1lRu
	aoEX3cqvf4duy7EdG1Ev28n9ON89+68MVQJqUuZ/KFT3w2aeJaEdS/C0of6zi1yKha5dnsKDCcK
	Hxdjug9K32be6HH4YsmREp4bFvmgbIhV1mtLN2m8xd
X-Received: by 2002:ac8:5d52:0:b0:560:3d0a:6c9d with SMTP id
 d75a77b69052e-5609bf06e4amr248199931cf.62.1798395870038; Sun, 27 Dec 2026
 10:24:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227123318.615-1-hacenbm144@gmail.com> <20261227171409.GA133626@l14.localdomain>
In-Reply-To: <20261227171409.GA133626@l14.localdomain>
From: hacen BM <hacenbm144@gmail.com>
Date: Sun, 27 Dec 2026 18:24:18 +0000
X-Gm-Features: Aa3M54oy0bUyg73pwTvdi9HKE6sbztDzOjl-2-KvsC41z7CeTxwJkizk5ziZA0M
Message-ID: <CACxOQYQvYMpZxsM20iLmtY-wEcgj_g5LT8TMt1=8Xc2LYsyy3w@mail.gmail.com>
Subject: Re: [PATCH] tty: serial: samsung: Allow baud rates up to 4 Mbaud
To: Henrik Grimler <henrik@grimler.se>
Cc: gregkh@linuxfoundation.org, jirislaby@kernel.org, krzk@kernel.org, 
	peter.griffin@linaro.org, alim.akhtar@samsung.com, 
	linux-serial@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_102431_542635_4347D128 
X-CRM114-Status: GOOD (  12.98  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Henrik,

Thanks for the review.

> Does the vendor kernel for S22 change the max baud rate in the same
> way as done in this patch?

Same place, but a higher value. The 5.10 vendor driver (exynos_tty.c)
passes MAX_BAUD to uart_get_baud_rate(), and MAX_BAUD is 4800000:

https://github.com/LineageOS/android_kernel_samsung_s5e9925/blob/lineage-24.0/drivers/tty/serial/exynos_tty.c#L87

I used 4000000 because that is the rate this Bluetooth chip uses, and
the highest one I tested.

> The above paragraph belongs below the ---.

I will move it in v2.

> Please test on 7.4 as well, you might very well discover some other
> regression when doing so.

I will. My tree for this phone is on 6.17 so far, so I have to bring
what Bluetooth needs to 7.4 first. Until now I only ran the
set_termios code of 7.4 with the change on my 6.17 kernel. Bluetooth
starts with it, and it does not start with the unpatched 6.17 driver.
I will send v2 after a test on a real 7.4 kernel.

v2 will also have a new first patch. The Sashiko review found that a
clock which is too slow for the rate can give a divisor of zero in
s3c24xx_serial_getclk(). Please do not apply v1.

This reply was prepared with the help of an AI assistant (Claude).

Best regards,
Mohammed

