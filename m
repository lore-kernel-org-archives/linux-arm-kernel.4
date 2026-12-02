Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00664606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 13:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CrdUHFiR;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nbB2bit+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XAXl1TmktbuKeqAPByZ8GS2HntOSMFa6IHWcVdQYdTE=; b=CrdUHFiRAfi22EHbR6MSo+nDXs
	qFf1zZyDimrpfeTa43K8aGgSlgHBHwAWQ5pzp7SRvAnrOIxpuImDIa9yxXD+i/rZOfNTbs0xvMCoo
	fcIl01/eWW+33cOUS1stdgDyCljFeORm7BiAEcPvBcDgvDHNRdKJHMoqbrLHxqDh8aPHN5wrmnVkS
	KnqlSfohAXHOqxkPx04im5CN81de74rd/4JNlVO/sorwMa/CTpRiFhTe7K2PrlBcliMC1OvmsDEwl
	+/jNV/q7a8mkjxXxYTvA8itsnUtPetvn2ERODcl/ECkZhZFwY+Cs35KqnZiMHC0JsDYNnr+hIALpV
	GsGnhkwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkUU-0000000BbjZ-2Cix;
	Wed, 02 Dec 2026 13:35:23 +0000
Received: from out-81.mta1.migadu.com ([95.215.58.81] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkUQ-0000000Bbio-3nj4
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 13:35:21 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=u+tGKTpcH4H+7A1QBpIDgsXnV63qTdltUEnxP1Edw5Q=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796218516; v=1; x=1796823316;
 b=nbB2bit+UytUgxl1sk0Cc6VcF6Xs6TeZeIk0vNk3otbzoswU/AKbSlDxTZKvC1GUThGlgo4m
 it83hbSH5kUTQs8AAxAX1zOcYZ3dcRnj1LrazWj4yDbCRichf9ZVDvgsCm7O8AHQ66mGXrPFX82
 IhcukjFsw1zUyvVIzq4sep0U=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 94b39022d8287141;
	Wed, 02 Dec 2026 13:35:16 +0000
X-Mizu-Trace-ID: 94b39022d8287141
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso6281e87.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 05:35:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFG1xH/vVABLRMsB6xj/8l9ICqlryKuTOTmWGvDOxahiuBJAaW9zAQoJy69TFO0eikGoFyBcu6t1+Khj4ceK4WL@lists.infradead.org
X-Gm-Message-State: APuU4Z+3XhMGMuVbjabZxA5x4OQEtoF1uL+hFuNL12qEdR0M4MJCDUd8
	HHJ/P9vfHJJxqkIQ/ZqfGaTKbMGW86rE88CI4wBsr9aAFf9S3LvSFpRPbDic+E0m31Ey0c8VvvG
	KiDyeqy9EZm5Heou6x2CjLpvccc3JVKIyCeJbVdB0
X-Received: by 2002:a05:6512:3f04:b0:5bf:f1ea:16cb with SMTP id
 2adb3069b0e04-5c36ee48c39mr139757e87.4.1796218514823; Wed, 02 Dec 2026
 05:35:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com> <20261125-host_gicv5_fixes-v4-9-0469743c47d8@arm.com>
In-Reply-To: <20261125-host_gicv5_fixes-v4-9-0469743c47d8@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 13:34:38 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxkGueq44XfaA4Fqxg4eXa01syukXgncy1gJQGXRGhYJw@mail.gmail.com>
X-Gm-Features: Aa3M54rf92m25g4In9ERYweAbmKRSuIVclEGGeJnpesXev5K7Hs_2NaROsQjsgc
Message-ID: <CA+EHjTxkGueq44XfaA4Fqxg4eXa01syukXgncy1gJQGXRGhYJw@mail.gmail.com>
Subject: Re: [PATCH v4 09/13] irqchip/gic-v5: Clean the allocated linear
 device table size
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_053519_651379_7254641B 
X-CRM114-Status: GOOD (  12.64  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sascha,

On Wed, 25 Nov 2026 14:40:31 +0000, Sascha Bischoff
<sascha.bischoff@arm.com> wrote:
> When the linear device table exceeds the kmalloc limit, the driver
> caps the DeviceID width before allocation but keeps the original size
> for cache maintenance. On a noncoherent ITS, this cleans beyond the
> allocated table.
>
> Recalculate the size after capping the DeviceID width.
>
> Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> Cc: stable@vger.kernel.org
[...]
> diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-its.c
[...]
> @@ -594,14 +594,14 @@ static int gicv5_its_alloc_devtab_linear(struct gicv5_its_chip_data *its,
>          * kmalloc limits so that the system can chug along with a linear
>          * device table.
>          */
> -        sz = BIT_ULL(device_id_bits) * sizeof(*devtab);
> -        if (sz > KMALLOC_MAX_SIZE) {
> -                u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE/sizeof(*devtab));
> +        if (BIT_ULL(device_id_bits) * sizeof(*devtab) > KMALLOC_MAX_SIZE) {
> +                u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE / sizeof(*devtab));

nit: the device_id_cap line only changes whitespace. Better left out
of stable fix?

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

