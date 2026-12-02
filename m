Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F306606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:03:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gbYgomxc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=aF0iX4fU;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RYjTF2bq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0LC/j2lGOGRmTmckAu4Trd/cFPBtOtT6tP8+W/allS8=; b=gbYgomxckd3ffI
	Smqh/jMWYmQcULlrouvLB0g5fvcCJ/fFCPi5SgY6cm56XSMp/eYpWFijBxOJ4cCNFCA3TRaf9Eoy6
	36yBrJ2Mdo7a7qG8Fe+vHfm2SINGfTTqpwaOjrvLsL0Bd2sZhqP2DHg65du8yuZbjrvpYW5iAEz0a
	cG6W87J+Z1msUD6WWa5ULMkv52MYZEuAlGd+9NrHoT5NzJJbwae6TNETNu9677aW2ALu2v8yAVjnr
	n8asMf+c9ydtU1V/lIER9CMvwFByNgkm7mYvMNEPx6Pb8/6t30G4BEEcOuw5q7s6BHxcs6TD7l1SX
	l6tacHuVrKg+uwwkMskg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi7U-0000000BG0p-1sR2;
	Wed, 02 Dec 2026 11:03:28 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi7S-0000000BG0g-40bq
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 11:03:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=0LC/j2lGOGRmTmckAu4Trd/cFPBtOtT6tP8+W/allS8=; b=aF0iX4fUL5pY7NGoaptl3Lcgrx
	ERG4JOweBXutOftz1GmXvx+RbvEt0Pok88NQS8DmwbLsCSpH/1O7LxMpW1d2sosCY/8iYOM45wGk5
	4/bMkJgaarThiFlmekLkYjwgHQhW7cPlFhmqlYugZfVhVyBnzIrTIvaK8Fdp5+V6wrODSBZjpBQK+
	KtpwgUJyi8DfsoUM+vfVCV9dOHfj2DOABwW9rw8hYkRVar+sDohqDmtm5ex2csjo/HffJt0TCvdzK
	g+3JPoRg6dTeyUSgd+ecOERlCpkBB2P4vaccXmsn27SObMgvUNwXWWusg5xiJiT15GX59pipxC4Hl
	8Ah664WQ==;
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYi7M-0000000CCko-3TUC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 11:03:22 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb606491faso66382415e9.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 03:03:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796209398; x=1796814198; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0LC/j2lGOGRmTmckAu4Trd/cFPBtOtT6tP8+W/allS8=;
        b=RYjTF2bqi+2yreav3HpeHEAhGxjskQLP24+Z+U/Qh6H65yiIVT1Ki2I3WIyLCwbQfV
         tKZzkENf88gRmuznBv1iWGtKlQVnvjGmktRXR6P3l1pqzRSpYrNkiRg2HRvIw4PvPzsF
         9BbB6TQEpKcu5qI1Y728ECh2o74//cBctci2ZMg1hJghhW3prYfHbHUryIzoMyC/qjb1
         1HALeI9BHziOPyzUskbba03c5Xed14vadzeMfOGe6otpmP7j3XE8Rj2+Sz5PFZFsZcTS
         onLcSw5IrW2VLvfFzElkaeF8nwtfVGfFVXJQmH3RnUDKk3k3ENVbyXIKShQWdZO62O2M
         YYWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209398; x=1796814198;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0LC/j2lGOGRmTmckAu4Trd/cFPBtOtT6tP8+W/allS8=;
        b=2cTEyMWaUG+0fBuqp54XI4PbtCk6ocNdRJKDgS08nHDhplXH/Qzedmdrktmqbme1DN
         cI1memt4KV7GBM0QGf32D5wV35zztzpp98dF8zAMsOC+JY/GIZV2f5H6jAvNOtYEt6YP
         Vn2za3T6hue2+zTU6Hh7MZNcRK3IraGtnPF466wOQrbqn8DQDp2ZjUL8+hinm68owkz5
         PBU9hn6GLQjh2VTLKs2F2HgusXgEOzv3mnVtJ1hy24ByyHs94WwuQ/PxxgfU+hfrMMrg
         Y7GYeXybWtBeZwNONLnyL4fRcQfSZamxwtrKCh1+C+ujc8k2A8GIcJDD9NfUOzmbTvB/
         Udig==
X-Forwarded-Encrypted: i=1; AL+hErHrFV+GB2iqfr8TvEO15QLbzEnLm7y60YuYxJdFGdUQD/zdk2YlA9s5+l6TQKXik074UE6Z96YAsr7EXfdmNgIC@lists.infradead.org
X-Gm-Message-State: APuU4Z8ZSLfUjMf9+WD/wsVIWaqf4Fect1q4vige4dOb0YhEDZxdnIgY
	ezXHirQOZ17Zl57ecEBAR8Se4XMtlJNZIJB0RWeubS2b6w2VmBjyi0I+qvB9YAmMIyM=
X-Gm-Gg: AZFdTZcLakQqfKCiB4m2bg5IlcrvVwmbeDDSen9T/AKR5AN/FJyYdcyP74NZGvQUZPf
	MbpCt0Hghqvhm+bNotVuPoj3YCfKjtyrVc5ALxI1vQbu5DKTZDiSN+lRoH5D4POkY8tdHAYuA0D
	lW57QuE7nX71SS6V7aBELTrwXJaQ8AeCx3DndrN2PQCzGlEmP9pG7HK1vQbr1opEiMj2cFPJVnT
	P9ia6jG/iJPXyJxUDmygKlXXk+k3VtVoVXWExkbykBh8dAqQ/h6k5bi3LeAjR520tth8jw7PtMo
	z1OXkUt04EKrQVS05rsZdW2E70tgFUDG8lkgit7c4SIQTu0/KKUGzfjVL9fRq44mMnSkKKegHXh
	i5ER51wsOenFkeZl9slMAC6wRoNKbsqlCS7CzumeTBOeDb9HfIK2bd05GF24wqXc9CAHJvBp3BN
	b7NqHOHxFzb+AjJQnJJbvQUGO9tx9r11ksfIOJ0NgIqr9pCpCjWTOc4pRbkGNsZHhxORA2TeeT/
	FvfTVBlaD07LL4rzE6kncpnqsH8hWWSKT1utM44sRnthXFVPRwQ6YAj3i3Cl03CBhFrxcyYJ4Pj
	Qs9EZQj4N2F2Erif/02guOZjdhrY6lAd6CA8+8m6AuhZMlTr8+RJ1PQOk24XODx4OKi/1mUSgnw
	yYnLw+g==
X-Received: by 2002:a05:600c:e549:10b0:4bb:a60a:fc8 with SMTP id 5b1f17b1804b1-4bba60a11d2mr303884845e9.35.1796209397736;
        Wed, 02 Dec 2026 03:03:17 -0800 (PST)
Received: from ?IPV6:2a0a:ef40:ee3:3401:1397:4c5f:e4a1:9cb6? ([2a0a:ef40:ee3:3401:1397:4c5f:e4a1:9cb6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm774948435e9.1.2026.12.02.03.03.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:03:17 -0800 (PST)
Message-ID: <662dd13c-1e75-4b2a-b80d-bb112560078f@linaro.org>
Date: Wed, 2 Dec 2026 11:03:16 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 8/9] ARM: dts: omap: dm8168-evm: Correct SD card pinmux
To: "Kevin Hilman (TI)" <khilman@baylibre.com>,
 Ettore Chimenti <ettore.chimenti@linaro.org>
Cc: Andreas Kemnade <andreas@kemnade.info>,
 Christopher Obbard <chris.obbard@oss.qualcomm.com>,
 Roger Quadros <rogerq@kernel.org>, Aaro Koskinen <aaro.koskinen@iki.fi>,
 linux-omap@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org>
 <20261102-patch-ektor5-dm8168-dts-v3-8-9bd6d1d128f2@linaro.org>
 <20261201171619.4193809.khilman-81486b70ebc0@baylibre.com>
Content-Language: en-GB
From: Andrew Goodbody <andrew.goodbody@linaro.org>
In-Reply-To: <20261201171619.4193809.khilman-81486b70ebc0@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_110320_917870_E446DE86 
X-CRM114-Status: GOOD (  14.04  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02/12/2026 01:16, Kevin Hilman (TI) wrote:
> Ettore Chimenti <ettore.chimenti@linaro.org> writes:
> 
>> From: Andrew Goodbody <andrew.goodbody@linaro.org>
>>
>> The SD card lines use external pullups and so the internal pullups need
>> to be disabled so that they do not cause contention on the lines.
>> This bug was revealed by correcting the effective bit mask of
>> the pinctrl device. Use the correct macro for DM8168.
>>
>> Also fix typo in comment SD_DAT2->SD_DAT3.
>>
>> Fixes: 86800ffe84055 ("ARM: dts: omap: dm816x: Correct pinctrl register")
> 
> This commit id doesn't exist upstream; it was probably from a local
> tree. The commit with this title is:
> 
>    158ecce9c32a ("ARM: dts: omap: dm816x: Correct pinctrl register")
> 
> which was merged for v7.1. I've applied the series with the Fixes: tag
> updated to point there. Could you confirm that's the commit you meant?
> 
> Kevin

Yes, that is correct. My apologies, I must have taken the the hash from 
my working tree.

Andrew

