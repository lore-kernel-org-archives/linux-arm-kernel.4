Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16121606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 12:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YpnJX899;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DQaBDiD/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iZ+QGy37J0xoUJlcM/OoHGPv2UpC/RidEhSrqQXzawg=; b=YpnJX899XONGMg
	OHxCjuEXfAjS4i7mdBFr4mE0U4QlrgX9WbcFc2/bBNF6Yh1LV45mAInWPRlbUChlOzM7YpE26nt9p
	lVv+E/Fs3jQDHnN98bFusOyTI9gZl0b/r9ZPFHH/n4LopgA3jOhbJOu+nrxAxK6lIZfXRhC2kblVX
	A8tiXbU4FbCu8qc0tk6wNL+0YeMiHPMH1jClBD3OKIlR5SjLYQnuLDEGd/K6qx/lGyNKHJ26BICq4
	EOv9oZyV8NI4fSpO6uZukeQOheFZ3tcof3dz7Do9LuhtFLTOztZOfFwExC4lzBIZRwlnM+KaWz8n/
	KF43NGM1Vw+aBu8IDo0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdZD-0000000F5UQ-4966;
	Thu, 10 Dec 2026 12:48:11 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdZ3-0000000F5NV-0gPx
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 12:48:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796906880;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=iZ+QGy37J0xoUJlcM/OoHGPv2UpC/RidEhSrqQXzawg=;
	b=DQaBDiD/8t5n9SbS6z1VtLFR0/8Jf5S1DsoUhGEUf1l6OPJ2urbbshWBqAj8brVDQrpzOE
	0UV64UXZgNkquRtHxyJNW8q7cy/uYWlb3oOOWGZnGuyEpFAMpZGTljMgs3USh3pNSM6JrB
	fuFtDbPq7t75qV8KsF4X5tVzV1eKrOo=
X-MC-Rep: binary re single
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com
 [209.85.210.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-320-ud1XzjwIP8yjTMzDgrUY5g-1; Thu, 10 Dec 2026 12:47:59 +0000
X-MC-Unique: ud1XzjwIP8yjTMzDgrUY5g-1
X-Mimecast-MFC-AGG-ID: ud1XzjwIP8yjTMzDgrUY5g_1796906878
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-84c4dce8182so2286368a34.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 04:47:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906878; x=1797511678;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iZ+QGy37J0xoUJlcM/OoHGPv2UpC/RidEhSrqQXzawg=;
        b=cCy0uw96ju6D1qEiVoE+VKhwIlY0TcnDkiKs3nw0i8HbFcNYXWi7zPkOQYBb4BkPXi
         LxS2Hc3UHkVTNtjzChQtOIP+1rpxGnCCzSiBgPRPQ098UJdpt2Q3HZ16KbJ4kRwv9zgy
         Az1ipzLTC6PnfACHhuaJgoiqmf7oGKM04DCTHdc9KKmmKID02c6YVtn6dAIALNX3lqK1
         joy3GCA/gSJw6x66aQSXZo8F6M73rSfzDFdsANdHtj1+lZbPoflhFj3RuT/il+wzBln4
         8mDC01NhBibrD2sU4Uzh5pUsaBN0L8upYlx4GXHWzQF3Sak28qQC9RjcCX5OQMQHsJ7j
         rGcA==
X-Forwarded-Encrypted: i=1; AL+hErGg+94Rzv5lJ1oyHCMmwPH1AibBp+ZdK4Lv9igxDCGWb9RQKvT1Oy8xrU7ih53gGR6RcEJYzDPnU8i9cnU2oUaD@lists.infradead.org
X-Gm-Message-State: APuU4Z9uUchkFeJzQGDyLhDINxbhR/nm13CryKRKy5QjZrzEIHwO1ScZ
	i4D/JcQF5gHpyxSvFzK6MSPAlMCCzXKPTQlOGFsSwig3RIWGt10/SeFK32bxbVKrykSCmcGm6Hn
	c3evO/V+q485zVZNVCOBj7Qvuz719tKavqOUpOQD//fyCS0l1HuipmaDQwZDtJVBWHAmCvmmK5+
	i0
X-Gm-Gg: AZFdTZdRx907e+J5DkKe2QQOI2O4sFygmBtxdjLZibc5HI/kKheC+ucXp3V/GdWvDRZ
	LTVCuABXzn8a3DwhhC2e1hFQD4OFVAb8k/4oFY2xwHxzA+kcT8Oz4N3ZL8Zh+A33mG/9oygFHax
	lCN5vumPKOk930SgsyiZhBoV+7qwIZF6D8RBaRfquNxi914mGQ3dFV2zhG3LetA2V3k4n7mydez
	s3sIL2dSGE7qZWb9odscHGldJdJbc1/ovQnTr7naVKaIoiQWJjHJ5QEfHG6D9/7PWSzJlNiYFXh
	Z5Q1tKRlnqTKGjOia/7Y/9xmT4cdO7I/6i8JU3u0+bNFuA14+mHsMU5yUqbLqFBL3ACVO9xa6dh
	uzErNVO52Mub+Sh1SK4InwV66PS7OkZDps1hl9VSIx+dQxhfKIOLWUa3I5wLuDsliqRpe4e+NNK
	r0BUewBwRXGzJVwXVHLwut/gakKeuyu07XM913REwW5gnC
X-Received: by 2002:a05:6820:221c:b0:71a:e73d:afb7 with SMTP id 006d021491bc7-71c29c133ddmr4817184eaf.73.1796906878211;
        Thu, 10 Dec 2026 04:47:58 -0800 (PST)
X-Received: by 2002:a05:6820:221c:b0:71a:e73d:afb7 with SMTP id 006d021491bc7-71c29c133ddmr4817165eaf.73.1796906877804;
        Thu, 10 Dec 2026 04:47:57 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef? ([2401:4900:1cc5:ceb6:58a1:b4c0:e18a:84ef])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1030fedsm4145123fac.11.2026.12.10.04.47.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:47:56 -0800 (PST)
Message-ID: <9e433f46-5a0b-4643-aa90-bf416efa26f5@redhat.com>
Date: Thu, 10 Dec 2026 18:17:49 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] arm64: kexec_file: support zstd zboot images
To: Chris Down <chris@chrisdown.name>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He
 <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>,
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
 Nick Terrell <terrelln@fb.com>, David Sterba <dsterba@suse.com>,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 kexec@lists.infradead.org
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-3-a2965470b6f1@redhat.com>
 <axoOvAk5RNbx4Qly@chrisdown.name>
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <axoOvAk5RNbx4Qly@chrisdown.name>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: hdWP_fnMqai0nRNpNTzzT31duZoZVF7RifskkvoBSJQ_1796906878
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_044801_291176_082A898F 
X-CRM114-Status: GOOD (  13.56  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Hi Chris,
On 10/12/26 8:00 am, Chris Down wrote:
> Hi Mukesh,
> 
> Mukesh Pilaniya writes:
>> +	/* Uncompressed size: payload's last 4 bytes (gzip ISIZE or zstd). */
>> 	isize = get_unaligned_le32(payload + payload_len - 4);
> 
> This is wrong for zstd because the size is only in the frame header:
> 
>     kexec_file(zboot): Implausible decompressed size 3460855772
> 
>> +	if (in_len <= ZBOOT_ZSTD_SIZE_LEN)
>> +		return -EINVAL;
>> +	in_len -= ZBOOT_ZSTD_SIZE_LEN;
> 
> For the same reason, this cuts the end off the frame. You can probably use
> zstd_get_frame_header() and fall back to the le32 at payload + payload_len
> for older images.
Thank you for taking the time to review this! I'll get this fixed in v2.

> 
> Thanks,
> 
> Chris

-- 
Regards,
Mukesh Pilaniya


