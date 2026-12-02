Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FBD606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 13:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=utCOMqLJ;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CiXnS3Je
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7162G1984IVaRIN76pb4d37EWJ5slm3IDZOMELEIRVw=; b=utCOMqLJR1iHxgf8DOFKxmKi9o
	8Z78jh8QyB0wZpwfxCoc8nDDCN46ShN+pwzTq6TCqXWB7HiitBZ7lgZnDtCt1E3f8WNh0GxuRYS3b
	VPziXDLhFHy2HE10BLTXTD/e/lRECSFT8Lkc/yJpw7xNU/yF2zpAjHtOi9z+qvNNXAt01sPvvnkCw
	Ux17dHnzQx0GwVrX5KzdhewHt6/508uyO0WjUJV3IX8QfKcM4zuerBToSCM1wbJFAKAx0hqFiLqtP
	mxN3A88Z6+33PTwxs8xcSaXGY9Yv1z0/EUp6i+jelrdH5ECgaOVt93Y04RfJrSqm6EEM/jogNRvfD
	ZAoD6bnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkkV-0000000BeZt-3MOf;
	Wed, 02 Dec 2026 13:51:55 +0000
Received: from out-98.mta0.migadu.com ([2001:41d0:1004:224b::62] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkkS-0000000BeZV-0uZi
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 13:51:53 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=7162G1984IVaRIN76pb4d37EWJ5slm3IDZOMELEIRVw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796219509; v=1; x=1796824309;
 b=CiXnS3JeCG5I1aLQpgWtL96GLxlUXBcdDl0kH+WDxI8pIGWeH6yk7uoZQ/YKBAfok2c5XwDm
 2XCy2ZSket1eaN1il9U3nzsPP1jdbceRmH6NuUCalC4pJtEeegwAPkypaOF1ujBV4lhUhhVUyY2
 JHdE8Iku2O8qOjscTujb7iq8=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id cd7f4a6d77714552;
	Wed, 02 Dec 2026 13:51:49 +0000
X-Mizu-Trace-ID: cd7f4a6d77714552
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so4421e87.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 05:51:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErERE8rZBV5K7oKBrAVhlSPdzNjUho8YHw3+R9yBcF5zwjrsoBxSTN+Nx4sbBjGCneqLE3YddcX4C04vsijLcxq3@lists.infradead.org
X-Gm-Message-State: APuU4Z8ueaLcMAQLMItG/O/uDS0+MrnHJm37ih56wlln6LYi8N4kt/Oi
	qAi7X/ciEIzPEsY3RbQV6WhoMdaGnlAlsPFjhO+gkvUx35YONhY4IIQviI29Tqu+kWCkUI4SyDr
	meyM+dKiYWu+fiScBTgIFNX6coiGCFeG+rymZ+wH/
X-Received: by 2002:a05:6512:3191:b0:5bf:f060:c0f3 with SMTP id
 2adb3069b0e04-5c36e1b82b0mr182523e87.12.1796219503613; Wed, 02 Dec 2026
 05:51:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com> <20261125-host_gicv5_fixes-v4-10-0469743c47d8@arm.com>
In-Reply-To: <20261125-host_gicv5_fixes-v4-10-0469743c47d8@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 13:51:07 +0000
X-Gmail-Original-Message-ID: <CA+EHjTx-3C0e4cbhvuoZ2KpVrK7HA3XZTB48ohpD7T7V20Socw@mail.gmail.com>
X-Gm-Features: Aa3M54rmMo3Jp2sYoVTJNLnrVdRDVL289Ds5qLgFIqMDk2T4TNAoIPPWHaPTnyk
Message-ID: <CA+EHjTx-3C0e4cbhvuoZ2KpVrK7HA3XZTB48ohpD7T7V20Socw@mail.gmail.com>
Subject: Re: [PATCH v4 10/13] irqchip/gic-v5: Release ITS MMIO region on DT
 probe failure
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_055152_598594_44C3E9D2 
X-CRM114-Status: UNSURE (   8.08  )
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

Hi Sascha,

On Wed, 25 Nov 2026 14:40:32 +0000, Sascha Bischoff
<sascha.bischoff@arm.com> wrote:
> of_io_request_and_map() reserves the ITS configuration frame region.
> If ITS initialisation fails after mapping it, the error path only
> unmaps the registers and leaves the region reserved.
>
> Keep the resource description and release the region on that path.
>
> Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

