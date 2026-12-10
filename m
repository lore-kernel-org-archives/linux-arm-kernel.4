Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6021606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:12:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uALCGw4H;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gyls5A4I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QIaK2LpCLdK4CqekQ74SQ8a6RE8Ce2iPKEggR1edg1A=; b=uALCGw4HPrtgM0
	pI7EEFD0iOKlesa4ZbW5TF5ER+WUlGZYc/8hIDev9o06Dd9ONTiGBtzv6qnHYe2g5dIVJk+0CXjzb
	nAD4rIrtRQSWLJ9sJKGpVMX1UjmAZ7rjTPHDEgUlh1/+X2dpi2umf0tusf0tVRRfw6weYmgckA8ip
	FAo3S7z4GT9HcJBMSouHZYTNc7PVHsGFv3RNCTPLUEV26G4b5R4yDuHnPEPGx87WPF3sX4A2HHHEt
	NjkNCT10JHkMZkmryLZ9iei9sh6OD2epesdYUGroAewC6kFMFBI9fPpdzNRnhRS0GhZGj62j822pn
	X4U39hzSJ0oAiwK1wC5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd0b-0000000EwH8-0iZW;
	Thu, 10 Dec 2026 12:12:25 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd0Z-0000000EwGo-1KM1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:12:24 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1215282a12.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904741; x=1797509541; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIaK2LpCLdK4CqekQ74SQ8a6RE8Ce2iPKEggR1edg1A=;
        b=Gyls5A4Iz5QYvg6bkyRIGqnTcXCImi0Kd+0alWAqFytTPady6Y8+PW+Ib++/e7yVPq
         dNCcE3QNOuvCJriXnY7Wm/s2mKkikZlZaqBgCId3WWfpvcbMRh0Ijw084TM87DdAohCq
         jNWuo9k/VS7Yvr9sALhHK80tEGXusabrVF72ZdXzf+DmY8WrfTrCgv9ke3FRHBjG+VsC
         Drzv5cKMrwRduTCygZX1iT4Rdy9BJV80dJQ2FpG9xookhyMw9/pBikrJhB35fwiZYuBW
         iFA8o4d5UFYYCfH6k9ue/20eag3dXK3IgEKj/Oi04cuD/HQTrQYoqkvws1qb4/DrhY/R
         eWGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904741; x=1797509541;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIaK2LpCLdK4CqekQ74SQ8a6RE8Ce2iPKEggR1edg1A=;
        b=klPWQLQ1dxRRXaTzQsApu1QXRJGmcrxX+34boXQCCS/c9i9xQgtS5NPYrTQwGh+cMF
         uNfeZl4ODSsrYfhU2N8UBVcepa/znsQi9TFhYcmqyt3DZOUKSoJvy539IZTRyp9+Z+9o
         ALzueo3VPxVfC/L5hcLqJrjl6FDouWeoGGvmdsIO6og2ksIvCPyY8Hkq9488ASRnfOzD
         LdxcVdx4s5Nc2lEj0vsEOY6CWfPBesW9zeDy9nCGsUVW9VsuRzhway85Hyp+qwNLL9oV
         5cK6BhnV7QsX3O3nz+2M9XNTyTdcDR3haNqiUJi8blxCe0DpJ5M1uHkpDoWieyXNI851
         QamQ==
X-Forwarded-Encrypted: i=1; AL+hErGrZdlLkFvEKfDM/9fWxn24gFobOPvn12+jkHfyjyiaDrswIm/sL0VR79tObf3oFr6/9hJ5BjIfWWp9/h2JjzvQ@lists.infradead.org
X-Gm-Message-State: APuU4Z/m/1KM609C5y2+vuPVn08T9fkEzRXZwmbP1LpN2VzlEM0LLwzV
	AlR/EqpQO1+MNzQSs/SdpQUo3MQ5NyOnlUsjidlTpvCIluWm7pBh9DNP
X-Gm-Gg: AZFdTZeRU4NF122W0K7uFARBjQY8pBfAJgDrkUyRLckoORguNiqyG3sJhtQYtFzb+8P
	VQ12gu+TEgeN63OEbKMLQ5BXxFWKjYm7BBmL0Lu3xkyx8uxqQkkTf9SBsy/J/KWFYgLTxP+8KjE
	y6ovHeeJiWpSGCc4yafdG64oMf7nEF162QzjXKeWpa39rOWrXXR9/3+nbiWX7DmceAxvabsVCyS
	6NrSVOsd9pvS/H1p+jw7mbRsRf86p0jIEWCJF03j4r04F5Ftxmnw34GzqqZAWBLyfBH6TMXr6se
	tQfcf1CLC1a6CeMcQ2duZIxrRuuBty9o2LPEGldYROsRXHI89nXxcbNn8LT99aWwVuv3Urdwh+B
	9DUkhls5AXFGiN3kwNlRj8N9c2y10eYrK1jP3OC7Ojh+422EB9OUnXl17kcf7j0aun+yUraRXys
	B+fzbKClwoKDd46lWaLIxuOhr/KK41DhCKOdZ9imVkcKgdZR0GzvkSdvlPFSKW8GlRJlbM3eEgU
	6t8kVnzD0VxLTLbG+bSJZ3d4SSDgQ3Hb+swRRzlfkK81TikQx94TEVCuZ3c0rdX8gs9jxQEIFJ7
	ZnecPiH+Gor7ELF3NHMA0AygdostfI+848LI+RWhdbyAImK7d9xjk0yk0CQsuFJg4ToRju1kfQW
	TJP8r+Q==
X-Received: by 2002:a05:6a20:e20f:b0:3f9:7db7:735d with SMTP id adf61e73a8af0-41c5b0ed859mr6145503637.36.1796904741406;
        Thu, 10 Dec 2026 04:12:21 -0800 (PST)
Received: from [172.19.1.42] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174734da3sm3457770a12.19.2026.12.10.04.12.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:12:20 -0800 (PST)
Message-ID: <ba88e05c-32d7-486c-a354-f53f5cc99f77@gmail.com>
Date: Thu, 10 Dec 2026 20:12:16 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 3/3] iio: adc: Add Nuvoton MA35D1 EADC driver
To: Jonathan Cameron <jic23@kernel.org>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 chernyakin.victor.j@outlook.com, cwweng@nuvoton.com
References: <20261117082832.1551574-1-cwweng.linux@gmail.com>
 <20261117082832.1551574-4-cwweng.linux@gmail.com>
 <20261122030647.70b41b61@jic23-hlaptop>
 <c88fd429-025a-406d-ad80-ec464db7d1cd@gmail.com>
 <20261129001728.41b338e1@jic23-hlaptop>
Content-Language: en-US
From: Chi-Wen Weng <cwweng.linux@gmail.com>
In-Reply-To: <20261129001728.41b338e1@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_041223_364622_DD7F2BAF 
X-CRM114-Status: UNSURE (   8.66  )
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
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Jonathan Cameron 於 2026/11/29 上午 08:17 寫道:
>> Would it make sense to initialize pf->irq to 0 in iio_alloc_pollfunc()
>> and clear it on the attach error paths?
> 
> Perfect. I'd written exactly that above before reading down to here.
> 
> Thanks,
> 
> Jonathan
> 

Hi Jonathan,

I've sent a separate patch to initialize pf->irq to zero in
iio_alloc_pollfunc() [1].

I'll leave the attach error path for a separate fix and keep the
iio_buffer_enabled() checks in the EADC driver for now.

Thanks,
Chi-Wen

[1] 
<https://lore.kernel.org/linux-iio/20261210114936.2437932-1-cwweng.linux@gmail.com/>

