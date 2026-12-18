Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCC7606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 17:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IAz9695h;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d3gY3Wtm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:From:Subject:Message-ID:References:Mime-Version:
	In-Reply-To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MrY/r7RpacfgpAeTio2aapMYVGVNAyxqUV20I9m+0j0=; b=IAz9695hJNS+YPbala3/V9sPCe
	0LyhLb4WDDNhPXNFEvARABK0K94W+02lQX7D+MXZsWUiqjFZHvQmXKVDftUH5cTXlV4eO7e8tCV5R
	563eU7cHgl255Uk3zWS0EKLIUZot+DLWftZBxKM/l7YT3ldgyXcQnl3VMy3OEosZjspj308e0gxyc
	G/f/HrG3CIuRspHdw7/qCuG2hVkv2OSujCwPUuZorbnZEk8pucfFpwzyn6Migx5Ptoigu2KrQdcKi
	DcumDJe68pzLuGjXxvzHxIvUGWFOljAKlJHSw4kRl+8lLSkY2MYVfQTOWt842t+EHK+EGB7TmJzoe
	wUAgU8yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebJx-00000003Ecu-11uu;
	Fri, 18 Dec 2026 17:00:41 +0000
Received: from mail-oi1-x248.google.com ([2607:f8b0:4864:20::248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebJs-00000003Ebp-1VGa
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 17:00:38 +0000
Received: by mail-oi1-x248.google.com with SMTP id 5614622812f47-4cbf700ddccso2010378b6e.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797613234; x=1798218034; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MrY/r7RpacfgpAeTio2aapMYVGVNAyxqUV20I9m+0j0=;
        b=d3gY3Wtm0HW5uardY5zVvhm5/PriCqNUdc8DMzwe1wY8xSO5BYApmvkjoKNdMG9xo+
         DwHh0dNUBC7wXt/elZElSTEqWF80UTw++JC/JHytDvJPiPRZbut/UYwl2CoPRJaaa0k2
         AYCrFeYi1Tc0eDw0JWjpoCa3b4wdgrKXLaO74Q9WELZK6k8QrXWZf4/sTRMk4iP92atC
         kh1APX7crWoOEEbaC2G6qHWUjLvvzlhGhtGB8+yBvWFaGSEGJzyInzoe8D3QowsKtTNp
         /tL6GW31OALmVEX11oYcSHvNVbPHyy6Gv5ReqWRerIEbSFgDOxahGgoINJMhIsk8sbAO
         sRNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613234; x=1798218034;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MrY/r7RpacfgpAeTio2aapMYVGVNAyxqUV20I9m+0j0=;
        b=uSq1YderTxxB41LNXiOy/iuscQOQvr+JVpnEv6Gh/KGvn0JeIyX0qnuEY7pmD/0YlZ
         hf/kIi25i3hTp7FX5dT7Z/LqTv3dcf4uW3rbru4XhKACMHvrnUmvzUEYpDC3lne6YW81
         70JuXGGtF8JCnYjl4YqIHjjwztwKHDVVNH4rUZuQieGfLtzdxXW6L8kvu11HEN6LNosr
         tnnNSZQZF1ELtp7i1TgIDZ2WIDNV910BiK2ARqfWkCxitt1r9ZDOxn22/HzO1ya2mTfD
         vVNlzMf3hNt3FaCW/gA/dX7meDPO0m9WN//PpTCQ+PSTg5++cWOu+Gghkp4BEA6CK4wm
         kuQQ==
X-Forwarded-Encrypted: i=1; AL+hErE4PIQgAaXmGN9dt9v6kpE4LgJOhQJvnU6K317HtaT1DjjvF1rzkuKiXgVwLrc4jsNAflOx6BHUIhiIZEuDVNR2@lists.infradead.org
X-Gm-Message-State: AB4q+uHEoGz1+bBOa5Zj9i1B25xiJQaZ5H7DDn7/xEAHmacqgOamjF0F
	BxLEputzzlww0SrESOZYUM6HtEd9mX/hQDRLskEDsNN1x0f6V8M/9AQYb5LyVN9mueBkUEcysqs
	qADRiyW948+Z58NRjkdUfbEy6OPtP84pVtQ==
X-Received: from iola12.prod.google.com ([2002:a5d:980c:0:b0:9e3:2593:86f9])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:e82:b0:580:313b:1e44 with SMTP id 5614622812f47-58271b2a05cmr4411874b6e.37.1797613233830;
 Fri, 18 Dec 2026 09:00:33 -0800 (PST)
Date: Fri, 18 Dec 2026 17:00:32 +0000
In-Reply-To: <20261218070619.2954249-1-qirui.001@bytedance.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218070619.2954249-1-qirui.001@bytedance.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218170032.1260477-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] ACPI: APEI: GHES: Cache EFI memory attributes
From: Priyank Rathod <rathodpriyank@google.com>
To: Rui Qi <qirui.001@bytedance.com>
Cc: rafael@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	tony.luck@intel.com, guohanjun@huawei.com, mchehab@kernel.org, 
	xueshuai@linux.alibaba.com, lenb@kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_090036_401383_527948CF 
X-CRM114-Status: UNSURE (   9.47  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey Rui,

On Fri, 18 Dec 2026 15:06:19 +0800, Rui Qi wrote:
>   - Drop the RISC-V hunk. arch_apei_get_mem_attribute() is not yet
>     upstream on RISC-V (it comes from a separate "RISC-V: Enable ACPI
>     APEI support" series still in flight); the 2-arg definition will
>     travel with that series instead.
>
>   - Bound *end on the arm64 failed-EFI-lookup path at the current page
>     end, (addr & PAGE_MASK) + PAGE_SIZE, instead of leaving it
>     unwritten.

v2 looks good to me =E2=80=94 dropping the riscv hunk keeps it self-contain=
ed on
mainline, and bounding *end to `(addr & PAGE_MASK) + PAGE_SIZE` on arm64
lookup failure handles 4K/16K/64K pages cleanly without the extra
fallback check in ghes.c.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank

