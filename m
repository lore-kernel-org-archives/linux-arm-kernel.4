Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05277606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 10:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vhXOZALg;
	dkim=pass (1024-bit key) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=gLhhaQr8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7u/XVRrgkFg2gedR0QnrVR0j80Hi5zz/8BnwwaGQOfw=; b=vhXOZALg3xZkQXWht0Re+UWRch
	bFg7HRAcRIFk3CIkzwTUyksqZBiqCeCXd/3u9QnxVM8NUiBVQV3LtoWd8HbDhsxDjXEcA0+qrt2oL
	x615yiyqAG4xFWpDIGA3Mn1xH0Nokb0wr3O4V8prNCGh1CaJT3o+tRektRuEo9ey+cmx4Q/cwrTMf
	hPu7aAb/phxlz30nr/eP69USSr9pWIn/9MpL5VlvELijl5/PsgQuxQljm1eKV0drx/b9AW4dTTKbc
	gW65xWSPL+vXp+YzlXQnK+u7K5cDGVCh1S/9jquSe5JgOhqo4dcKvztg2zeRVtPDn/jL/V1Wsx8cG
	hcP8UU4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbH1-0000000EXZu-1pUw;
	Thu, 10 Dec 2026 10:21:15 +0000
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbGy-0000000EXZ6-0yEU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 10:21:13 +0000
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1b5ffcf160dso468724c88.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 02:21:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796898071; cv=none;
        d=google.com; s=arc-20260327;
        b=E+7pZKjIybCYtbBbPiOicLssSeUjxqBlPg7YWFSlSIELiQBd6QmS+Tdk46mRACQ1Rf
         XbQHseE5PqwfDjJzy73M1P4ZlmnDXqFoa3aT2RPlHBx55boWZLPfHVXWgTh1vGabdFGB
         tq0MwPo6YtgSXnOE9vAzFnlxE8xMP+ch2ICf1pU3nskvtjuT/QwB5Wq7O7w02my2YzbE
         dtZ25rBYIxzFft2idIdyFn2SO+kw+0URMGE97NsegGKI8z5bD9AwedT1JXLHutmuMBN1
         +HKZKMeqTdxluSupuZGcHsnOGftagHsMkiXhqo2CVK6xo6bS8m8Tegvv+n4WOdZYaQEY
         s3BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7u/XVRrgkFg2gedR0QnrVR0j80Hi5zz/8BnwwaGQOfw=;
        fh=lzejyy65dH8faphmuNXMv8l58z5u9iPfAHjCuemdoEs=;
        b=sBEn8lCTFNNDn3NT+Axj/jlSk2Hbvi8L+eTGS6chsY7gVRNhEbydqQOhVxesf5MY9D
         a6ER930dHRoMYnqw0LaQXa2Anlq/bEWhqweneLv0Cj87kW3LxaULKM1DqupnjYoXOppD
         GSXz5jQcoBqVFC4rn0WnGYlxpMW6+vb607bJicgCWHYIhkPT2eXPWa0XTz/RsqwtJM7s
         vGapiEXRHNGW3QqNWRFqqbIJ05ZAS8cEF5/XCA/rEq8oawYxWhWDLCAfMwajd3TeEn4l
         C76QGPM90Ozije3W7htAwjn4KLP5kHr25y3nJ5hVDmH9WOdV31+LR5mUZJGF+5ZCyHzM
         S0eA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796898071; x=1797502871; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7u/XVRrgkFg2gedR0QnrVR0j80Hi5zz/8BnwwaGQOfw=;
        b=gLhhaQr86DF3nGr/fjArqepVDSDxf0/iuKtQJlmCzfzQRZye+1fkeA0yYRSCq9BtR5
         xB40yqM9k0J6chTiNfur3CklCRc5cBHFP/3m7nDqy91zcAKOAqCKl3Dkd7V843iIXnDU
         7rE5TR6CktNvCxhGOYHwA0XWN14kc+TSRyRgc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898071; x=1797502871;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7u/XVRrgkFg2gedR0QnrVR0j80Hi5zz/8BnwwaGQOfw=;
        b=MRi0B9fPo83C6G2mkLz1DOEdAqEY3Uo/zQF/KI++Sz/k1XKLeBBGdzvH6s1SWDT1xe
         FtQ7QiBFjEzzJEkpjn6M2G66dxVSK1+0+D4nfBPdWYuQLZXW42eVcpVFR1Nt2R4gANwo
         T+kRe/OPGJg4pSmBdwDyPi2oun1MR1ETapG5odCdQsMba0XpQOqkioCxs94hB0l1KzRW
         xM//vFPj6GgFHTEwgTXTSE1FfhNuovuiW3Iw89I2tkBshBcgT3XfWZpwwqkLRWyGtGM5
         y6GaHubAGnMzFgH1QYwGpWZVozFYpFcw2n0NOT1krRLeWIRh69jkFw7gMom6u39xtjWw
         CwVw==
X-Forwarded-Encrypted: i=1; AL+hErFTx8oJKeenM279vzNnEVhvcqq3IQfq72mORYrNZh/wjMBL2OXsK2T+o9h7bCbCRfyTZjE3E5uncWjcbgYbFkVm@lists.infradead.org
X-Gm-Message-State: APuU4Z/f9vOWPiwWOHsyt72fthMRdwSt0zVCT7Z6EidB4S2hW2nDYF9V
	HARM/nQAw49tna6cf2jhtD/pJbF3NmGjrcboztKj7PLB4w/UvJyIQ0keGfSpCdm+9PbZpKcywuw
	jG1+vB5McczrQ8KLcB6Wjcr+1UqFwSwTo+UQlUe5xpQ==
X-Gm-Gg: AZFdTZftjM0GnPlHZNB4F2TR+B8QZU1N5WBjVPGP10laGoJK7WzSdCastig662uzKkV
	4Y+ohVmkTvNIQ5sG+UWhGi4drs/qt8so347f6IOSPjHiAiOEtZLtc3Rxdn5D8WgFyJkH8sc72vF
	oqyAyc+FXRP4GH0kOwwF+jkiQPCfJvjyQIn1ojg1fbGW16df++5pYx9nh1Es2cUGn++E2sdlGkV
	sj0P8AXnD/zLaiwbp/4sbgEDYsRGPE4+fk+0Z6eFnVQNR7nNCX6XiKs8TtpMvJnv17iN99LJTe1
	m0cWF/xgG9/spT9fEZnwKxDNcDDDOjs5te8aKmOsHIqqRqU/UF7uajSKCZ7qlUbDic53smCLXeJ
	naRmGbOW6uPN3/CPi9F0o6Zdc1pRH/BNbsTDT0Q==
X-Received: by 2002:a05:7022:1309:b0:1b5:2988:eba7 with SMTP id
 a92af1059eb24-1b5fe895817mr4427789c88.41.1796898070762; Thu, 10 Dec 2026
 02:21:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210085155.7-1-emfox@debian.org> <20261210085155.7-3-emfox@debian.org>
 <CAFr9PXn_ofCNYdMWqA731izLX4KmJH7i-yFSiZSxot2qRj_Jcg@mail.gmail.com> <0ba9bac6e03da2006cec7bc55a10f510@debian.org>
In-Reply-To: <0ba9bac6e03da2006cec7bc55a10f510@debian.org>
From: Daniel Palmer <daniel@thingy.jp>
Date: Thu, 10 Dec 2026 19:20:58 +0900
X-Gm-Features: Aa3M54oygJN5X1EpADft9yb1bEHgF3URkEOLXxdu7H_fWH8pURnnHem7rbTcsBo
Message-ID: <CAFr9PXnyeZ5fb_jjP--6XTSK7ut6M3D5KWjMUSAcqb22sQ8aEg@mail.gmail.com>
Subject: Re: [PATCH 2/2] watchdog: mstar: add the M7642 watchdog
To: emfox@debian.org
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Romain Perier <romain.perier@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-watchdog@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_022112_494519_C7AC4FD3 
X-CRM114-Status: UNSURE (   8.87  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Emfox,

On Thu, 10 Dec 2026 at 18:16, <emfox@debian.org> wrote:
>So it is the same watchdog rather than a second one.

I have a feeling you'll have a few things that are the same in the
same block as the uart, wdt etc.
It seems like they took the same template for that block of "low speed
peripherals" and copy and pasted into multiple generations.
The weird register spacing seems to be because it originally comes
from an 8051 design. You might even have an 8051 in there :).

Cheers,

Daniel

