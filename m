Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6F4606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 15:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QiWtRLv3;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ft5yAOM3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=; b=QiWtRLv3EJLjFCXVeBOQv9odZS
	8fC6d0A1Jm4Z1V3KdnuLhDsr5cxaJAljyy74iAJW+SVxP2qgU4jQe26UPyZL9KtBcSsQ7UKkDZ6Sk
	Hgnmm1ijIx5zO8x0ClqXI6yVyTOS5AHacq81+N43jvlv1wBZPucdRg07r9GNLEjvRXDXWW70OO3iT
	389IseBKPgISiKQKKmBIxadwvISL2PbwkBkbhbcn9xEoof0Zoc3Z4YR8QgVCNrz63UUmev0DX7dbM
	Dv35G27syhyJr/ddhwb6kx+m2FcLEtoiPkba7jrt3yRZ4B8XtQSFn60lmoe82TOvpBRybXMwOjZMd
	cKMzGrpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVWF-00000000oyd-159t;
	Fri, 04 Dec 2026 15:48:19 +0000
Received: from mail-dy1-x1346.google.com ([2607:f8b0:4864:20::1346])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZVW9-00000000ovW-2qYH
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 15:48:18 +0000
Received: by mail-dy1-x1346.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1455351eec.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 07:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796399292; x=1797004092; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
        b=ft5yAOM3Lobju9TLFkB6s0R7zXlnNfqNyDnmvX1wcxf98SAj1nw4p2H5f7tO786phl
         nDjodicO+wezTVHti6F7RPt6+fW+jSxQrsU1uFCQem3A0hW7CbHU0ljGxv4u7eijOeVj
         gn0xs+Hlag2MEsRpmzhprRoVOp4JR2SQIHPZtOeSAaMEErmO+Aee2CZwUsObLB6Cfz+O
         Ixf0bkRNbeWIbcn/Y3fo/ALy4qX8JsKsLWRF7oc+6P+8XJhE/EFrOCcrwedgnSa0E5AT
         wlBVEYmhwmIFEKY1SPv+qzpcEIUcPk3xHhQxFAslF/Yr1hmzrN8Mq9l2+s1gmtQQ9k3u
         VIwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399292; x=1797004092;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dr9WZS2ZxgzvbJ7QGU3Ml0POPyVbkGay6U5i8MC6bSg=;
        b=NbWCT7R1TR1SJiqdKzresDnMAGfizQNjbADQilk8WFQUfFBW8iGFvsQGtGRRl051Hq
         ed0UBiVGSWqMx7ko5zEGdAVAjdxXfE2DuyHUMTvPO7UJWZ6wj2iWP9SCbvojoFaEZHck
         g9gM3CDC77d8930v/RXyq6Q4//so8bR5KlHacMcINzbbiio/Sw2zV7Q8BNq0BQkS5P/Y
         /FmmUAIU6+3i9UzwtkigFUVZUke12620GKrCHsfazp20z/mhIkkdLOhJ5uatxinIAVpy
         fmrYrfDTZIl5Z59MyQGAog+8jghqENTw23XeqoC7eT8ljfmt88Z2dh2VrJe8nFPE2sH4
         32PQ==
X-Forwarded-Encrypted: i=1; AL+hErGDBCwox0JP+7NXb2/IyqGUmOQGQBlFvG32JnXff7oF9sAo/lkYKA2ZW9rNdAhtiDxq/7gMxVNbP6C1vG5N14jW@lists.infradead.org
X-Gm-Message-State: AB4q+uFRyYy2H1WONZ94kEup2LaIVItpBvLomxEWL6E+UvX1/QNVtYo+
	H7MKORhae4kJHIHMHRueNE9D48ZC4Q2OQfe1zlY6cKrmmFvS/BJPx+smLjsdUhxCVNnt+TfY4M0
	IbLY6nJs0iUQjf7CuajcCiH8OLw==
X-Received: from dybnq7.prod.google.com ([2002:a05:7300:e507:b0:351:4a2a:1ece])
 (user=suseendranb job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:430b:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-387521e1bcemr2901220eec.30.1796399291578;
 Fri, 04 Dec 2026 07:48:11 -0800 (PST)
Date: Fri,  4 Dec 2026 15:47:50 +0000
In-Reply-To: <axErzFs_riTWoR9a@monoceros>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202001946.1226273-1-suseendranb@google.com>
 <20261202001946.1226273-7-suseendranb@google.com> <axErzFs_riTWoR9a@monoceros>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204154752.3621702-1-suseendranb@google.com>
Subject: Re: [RFC PATCH 06/11] dax/hmem: bind extmem platform devices with
 per-region alignment
From: Suseendran Bhaskaran <suseendranb@google.com>
To: "=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=" <u.kleine-koenig@baylibre.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, 
	Dan Williams <djbw@kernel.org>, David Hildenbrand <david@kernel.org>, Alexander Graf <graf@amazon.com>, 
	Alison Schofield <alison.schofield@intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Catalin Marinas <catalin.marinas@arm.com>, 
	Changyuan Lyu <changyuanl@google.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, David Rientjes <rientjes@google.com>, 
	Frank van der Linden <fvdl@google.com>, "H. Peter Anvin" <hpa@zytor.com>, Ingo Molnar <mingo@redhat.com>, 
	Ira Weiny <iweiny@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Mark Rutland <mark.rutland@arm.com>, 
	Michal Hocko <mhocko@suse.com>, Oscar Salvador <osalvador@suse.de>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Peter Zijlstra <peterz@infradead.org>, 
	Pratyush Yadav <pratyush@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Will Deacon <will@kernel.org>, kexec@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-cxl@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	nvdimm@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_074813_829808_356A3487 
X-CRM114-Status: GOOD (  17.60  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Uwe,

Thank you for the review. All three points make sense.

On Thu, Dec 03, 2026 at 09:50:56AM +0100, Uwe Kleine-K=C3=B6nig wrote:
>>  #include <linux/platform_device.h>
>> +#include <linux/mod_devicetable.h>
>
> Please don't add that header. I work on removing it and
> <linux/platform_device.h> already gives you struct platform_device_id.

Will drop it in v1.

>> +	struct memregion_info *mri =3D dev->platform_data;
>
> IMHO this should be const, I think that needs another const for
> alloc_dax_region() so that should probably go to a separate patch.

Agreed. I'll make alloc_dax_region()'s range parameter and mri const in
a separate patch in v1.

>> +static const struct platform_device_id dax_hmem_ids[] =3D {
>> +	{ "hmem" },
>> +	{ "extmem" },
>
> Please use named initializers here (i.e. `{ .name =3D "hmem" },`)

Will switch both entries to `{ .name =3D ... }` in v1.

Thanks,
Suseendran

