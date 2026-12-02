Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB692606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z1qmtMsM;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qt+nc3rH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wq20UbE7ryp6niKeAkBuuZBv7Dn3ftiuYYj6oFh5qj0=; b=Z1qmtMsMl/al0WjW/oKwiDubVM
	l4L3lv8OWGWpr6a7kizUK8T5uFXpa3hkS6GAFLehbstPINsUEj/bqsLJBUlNmW/6rkP7p2RsV2p+F
	gCwC4HsfQW83R8WTsULT2S86v+EjCsLoEeNNwjMr01k99NheIPxT/f6gF6zLwOyDqDsW1EWemhX1P
	AwTujohpglAvsMcnDUmsBbc4aRELDT+rXF8YgyHZwRte+dg76WdB56Bf1RuHcveOIYmo9wmVoehmF
	QF+C+nnx7h1jMi1F0uRMfbkhRW81VTMmY6GKIuInChDJWsR9PWEkGwkelB5Q+cYutSM3iAoYzqbQM
	nPrg5SIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjIT-0000000BSGC-30bt;
	Wed, 02 Dec 2026 12:18:53 +0000
Received: from out-182.mta0.migadu.com ([2001:41d0:1004:224b::b6] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjIR-0000000BSFT-0bwY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 12:18:52 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=wq20UbE7ryp6niKeAkBuuZBv7Dn3ftiuYYj6oFh5qj0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796213929; v=1; x=1796818729;
 b=qt+nc3rHrOsqQ5npKVpaI9PX+LtuHKhTQWiQvpNWWee7zM4/rnZaXSomwEObAQvouDySGiP6
 ya0u7luF09GvFKypbr1e5BKm+d/JxDtKa3sCTz6clQeDbQ37If9iIlwu6Z662xXZ6slJS5lH1H5
 gTLa7z1C2QKlBria964PcgZk=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 9b0f9d29396e5b54;
	Wed, 02 Dec 2026 12:18:49 +0000
X-Mizu-Trace-ID: 9b0f9d29396e5b54
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso5726e87.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 04:18:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHTosA7tFAW0FYfqqxH3n4BiUwVQdAxJFlwjkXZZBL+Zn6Ph63CBU9vIxH9KpM93p+LlXSI4N/YrF2njC/qGr/Q@lists.infradead.org
X-Gm-Message-State: APuU4Z+GPlqXn7WGzXGcDoZzh/yA05aYC7MnaJb3PluL2q/TR3pVg93a
	VwSM4x+g/iSN0zKaTvzcqUD0aRxS6fpBKzAV6E18zLCtQRwssnsqnA4wikCoHnnJBSuTGiMfZUy
	o1os8tX6jTOhqYJeEWBaIjHFNsndbrtgDAUDfzYL0
X-Received: by 2002:a05:6512:33cf:b0:5c0:7c6e:4559 with SMTP id
 2adb3069b0e04-5c36e06ef8amr145634e87.9.1796213926136; Wed, 02 Dec 2026
 04:18:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com> <20261125-host_gicv5_fixes-v4-6-0469743c47d8@arm.com>
In-Reply-To: <20261125-host_gicv5_fixes-v4-6-0469743c47d8@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 12:18:09 +0000
X-Gmail-Original-Message-ID: <CA+EHjTziWS7JALeZxDk4etAMpxw=gQfEAj-Ep-fa+mA9KM7dEg@mail.gmail.com>
X-Gm-Features: Aa3M54obXKsX8f-nlPe7fZFUGneFg1L2DbKvpa315QNBTKLIlHDsCvUETABL14A
Message-ID: <CA+EHjTziWS7JALeZxDk4etAMpxw=gQfEAj-Ep-fa+mA9KM7dEg@mail.gmail.com>
Subject: Re: [PATCH v4 06/13] irqchip/gic-v5: Honour ACPI ITS noncoherent flag
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_041851_321115_8B19DEDF 
X-CRM114-Status: UNSURE (   9.48  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 at 14:40, Sascha Bischoff <sascha.bischoff@arm.com> wrote:
>
> The ACPI ITS probe passes its noncoherent flag to
> gicv5_its_init_bases(), but the common initializer checks a DT
> property instead. For an ACPI ITS, this always selects coherent cache
> settings and skips the cache maintenance required for its tables.
>
> Use the noncoherent argument, which both firmware paths already
> supply.
>
> Fixes: a97efa5ba5946 ("irqchip/gic-v5: Add ACPI ITS probing")
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
> Cc: stable@vger.kernel.org

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

