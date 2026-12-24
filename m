Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505E2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 11:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZoTdMW9Z;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Td4zL8IT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IFDDIyiwauItd8QyAoDsWwwhx84PhlKHu9Hb7/Mr1Kw=; b=ZoTdMW9Z6Zocug
	/J/5JXDclhItKEy4qgxEPLvrfx8WOp0bhrwuSW6PRzgoDmYh1K1L28hXfVdILXHzTAyvYuYVz7lrr
	5zb0MiXSwxwQ2sw364jSMPkATRYX3/AGQuEVnr0jYb3IgSminmQUdKU9cv2NbVuzzEbT050JOCxoT
	Kfe/D78RTel0/vWRSI0/K7XyqxPlnsrjZajtO3NzO6TSjoZ4hFZFfMcDdNNtSJH6u0iM4iBLeqDTv
	BY1boe4tVfu2BVBDYASREqES87pqUar/i7bXu++tnrkUCkXERY/IYuqvwyGvIZQ4G5ofrjJBcW9CV
	tZvfPfBx1hB+gAg3S47w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgh49-0000000Ez3B-0mmg;
	Thu, 24 Dec 2026 11:33:01 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgh47-0000000Ez2c-1pOS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 11:33:00 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso3194084a12.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 03:32:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111977; x=1798716777; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFDDIyiwauItd8QyAoDsWwwhx84PhlKHu9Hb7/Mr1Kw=;
        b=Td4zL8IT7JY71tZPH0rki9/GxObuS+MssWutLqk2RxefzfIZKfY7jxIarFkXQ2QfdY
         BPpa07Pe85O2aNoCa4BPyk7x+9+AOyxGF+UGhilQZPtVzg/VEEmoTF1FZgoDU6AezCHU
         3FAj6KTm4iLkWdlPmoSRPb5/Kgv0tz64Wkh17v0VFhg09KZyOK8rII4kWUEpjC4Q+w6z
         Uy3wPIRxYHcnBt0VzwEh0hiyp+2kmaCIWxWj16f7Gz2IjR3OjMoeYgAdqY6tE3NTHDXx
         RB0prJijTt6tqb2Y0QxwJZVec8NxGeJiTE0uhQY/ukrGcQZSNDn3oI7NiE2Aa7ilGfRz
         eLcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111977; x=1798716777;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IFDDIyiwauItd8QyAoDsWwwhx84PhlKHu9Hb7/Mr1Kw=;
        b=IHJmGXmC0mM9UiveBuwHU4AeQ6LW1K0vlp0jfkhwe/y9k1dITzU64+NpZRuNdNlwRO
         ZuwcVz91srf42hErLLqfCC6xFn1r3Ppimyvuh+beundVetjQeoofZMYfIVos84SVlNNP
         dvuIKvvinfL1/t4bZIB5sjqz51Fv2og1iWLBZ7Tta9+4vxIKUcbYTP+emMiTGdvClrKL
         FVi9wL4I/FI8RMtm3yIbVgQU8kib/Ah7mHW11VnPqWXQCCZIamPlVrPsmZ+82VRzMMs8
         PKPHcoP8j62Wb9fdwqxf+brndVLOdzAy2FpptRSlZaLeTIQ+4F5GHBVgpxAX60CiIhyh
         bftA==
X-Forwarded-Encrypted: i=1; AL+hErG0ArQWPy1WEzXxzOH1KQQQDvcDAOowBAaNKql/NJpJBAFsnYkGeTCcEZT7OPfUoYzChr644Fvr+cykaX/gCBpI@lists.infradead.org
X-Gm-Message-State: AB4q+uG5g9MRylCtueqIXJO13N0C3s+mCLwJ05fbGWViEkzaKUTpErX9
	jlu83HceiRotRQkAkgYsJH22xD+mW113uonpQlSIQ3GWAHWPyua5ZmHP
X-Gm-Gg: AZFdTZfILL6zX21A6qcWOV+wrbIJTG1NAXiErDGCOXvfPYyNOHEyJ9/aJvkaaWlZYQK
	gRYOv1CLVD7Qb4WHVCy056C8XpqotZ6z8bO9d88lZvZZfaLWynnrbzbb/jBJIjL+R49yjXw/5m4
	HkbSm55yvjXM3otkF59aA7duLmUxcqq5jCSoHk14jhNZDGZ8XkiQG8dnB91QK1tkuAkwHK3Ktcy
	QhFDJW2Tmfg+WgFSkdN9HNWkzGjWR+dogUjWovmWCDRFOpeMD5TkXMYyqbFkFxcfyCiMidsp4rt
	9dD6ueHF83qUaPAGVETicfH+c0lFup1+LiYhQVJ9W8Mao8uptSSeGgNNrMKjEQtXYETRJceNWrH
	C11nco3xnixMGd+30yidZ8SWkcAA6VGFIn9MiVSqJfVWz3rlKRulQzxVrZ76WeQY9sxqw/8QoZn
	PQ+xb/n3MtahXZvnGRZzB4vFfT3zrnpgS3VHPLiCXZCgP6cwjRjLLmf2wREYPXn/sb0uAkx7KpY
	o4/ikk+MTXBJVAl+RSYdjS65h500Glt5MwWeOl1bUSFh8JcnOlZ41Ak7sw5/zb6gakW1e6OpKoZ
	tLfocerlXcTuvrutJbRqBmHQ9NJ7E6kMnh7DAOa2Itz1qiIfZKGhp8TTvll4Jw==
X-Received: by 2002:a05:6402:2809:b0:6c8:4b60:c848 with SMTP id 4fb4d7f45d1cf-6d2ff30023bmr4785422a12.9.1798111977014;
        Thu, 24 Dec 2026 03:32:57 -0800 (PST)
Received: from [192.168.0.193] ([194.183.54.57])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e686sm2580624a12.9.2026.12.24.03.32.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 03:32:55 -0800 (PST)
Message-ID: <d7552450-b92f-4cc1-b16e-bc91a879d7da@gmail.com>
Date: Thu, 24 Dec 2026 12:32:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: s5p-jpeg: Do not read past the source buffer when
 parsing tables
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>,
 Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221054945.67284-1-hyeonjunhong330@gmail.com>
Content-Language: en-US
From: Jacek Anaszewski <jacek.anaszewski@gmail.com>
In-Reply-To: <20261221054945.67284-1-hyeonjunhong330@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_033259_502786_6AB4EEDC 
X-CRM114-Status: GOOD (  25.64  )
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
X-Spam-Status: No, score=-9.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Hyeonjun,

On 12/21/26 6:49 AM, Hyeonjun Hong wrote:
> On Exynos5433 the decoder reads the Huffman and quantisation tables and
> the SOF0 and SOS headers from the source buffer again in device_run(),
> at the positions that s5p_jpeg_parse_hdr() stored when the buffer was
> queued. Nothing limits these reads to the buffer:
> 
> - s5p_jpeg_parse_hdr() stops as soon as it has seen the SOS marker. If
>    the marker is in the last two bytes of the buffer,
>    exynos4_jpeg_parse_decode_h_tbl() reads the SOS header length, and
>    then up to that many bytes, from behind the buffer.
> - The SOF0 length is stored without checking that the segment fits in
>    the buffer, and exynos4_jpeg_parse_decode_q_tbl() takes the number of
>    components from the buffer again. The buffer is shared with
>    userspace, so that number can differ from the one that was checked
>    in s5p_jpeg_parse_hdr().
> 
> Add a helper that sets up the reader for a part of the source buffer
> and limits it to the payload, and use it in the four functions.
> 
> Fixes: 6c96dbbc2aa9 ("[media] s5p-jpeg: add support for 5433")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
> ---
> I do not have an Exynos5433 board, so this is not tested on a device.
> 
> What I did check:
> - A userspace model built from the unchanged function bodies with ASan.
>    With the SOS marker in the last two bytes of a 4096 byte buffer, and
>    with an SOF0 segment at the end of the buffer whose component count
>    is changed after s5p_jpeg_parse_hdr(), it reports a read behind the
>    buffer before this patch and none with it. A well-formed header gives
>    the same register writes before and after.
> - Compile-tested on arm64 with COMPILE_TEST and W=1.
> 
> Found and fixed with the help of an LLM (Claude) while reading how media
> drivers use the OUTPUT buffers they get from userspace. I went through
> the code and the results myself before sending.

I assume that this change wasn't tested on the target device.
I'd rather not merge this change until it is tested.
I will be able to test it no sooner than in a few weeks, though.

-- 
Best regards,
Jacek Anaszewski

