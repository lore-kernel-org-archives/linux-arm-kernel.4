Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1336606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ncj9v2i/;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZVoznc/f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ga8cPQzg75wLJ4b2+ez3xeh5cIL/uniuiHEcDJ8WpAQ=; b=Ncj9v2i/l2RIOpu6kVQFW78tm0
	U6RzZtG9OZ8+ex7coL790lBvxRgTCC2HQFlXMKdxedm2sO+6w432EgcnVGeuFDR3T4FM9v82czSwr
	FxI1t88IOO5S82f5kWi4RJETMlaMRFyfHzA/UW8vW/Mz9BGxzW8PLWnm/ljnoyF/XSZquQeV3FMxx
	zxzJL6SBs93getPhPaqtP5zUlUqoAV2q3fJ9uXZkcTsYZnw3Z0N6ByaFnvb93SBKg44onXlNk5eXl
	jhZWaLgFu8fMxDHHdp6/tzslC5PvAFGoD/sm+GiWiki224iuB0Dn/q17VRoLRceGHqMGNg1UmHw8W
	2DJgRuWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiT9-0000000BIfu-0NHS;
	Wed, 02 Dec 2026 11:25:51 +0000
Received: from out-73.mta0.migadu.com ([2001:41d0:1004:224b::49] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiT6-0000000BIf5-1FtD
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 11:25:50 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Ga8cPQzg75wLJ4b2+ez3xeh5cIL/uniuiHEcDJ8WpAQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796210746; v=1; x=1796815546;
 b=ZVoznc/fudL2yj9WBImLOsn2ARkDwJ09HPu4s7abaXU0+MmlpnaN2r9Cn+KbKvHS7UJBzOZI
 O5e52gTNxMP0y2lE05tFcB4/qJDtD95QT0aoRx20rqtlVEfAkYnowfooWN9TsyljdfOKQR4EPga
 FfACvtefqh+rBJNVTpiRxrPQ=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 8f57f9f1edeefcb3;
	Wed, 02 Dec 2026 11:25:45 +0000
X-Mizu-Trace-ID: 8f57f9f1edeefcb3
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso3950e87.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 03:25:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEe3GBWf0Lp37JtuG3exbkwKW1oFY2nVbawJSsXTSK6FaWXlLgoT7ovsIjRfRR9T2CK8bijPm0X6S4wup4Z+a+k@lists.infradead.org
X-Gm-Message-State: APuU4Z/irnKKmYFF9S8lJNW1v1XD0NVLDQ7DURmRGW6jjeCIlMDvikeD
	nDC9byS0F/oZj3SA70niMUVHhI/rQB4DVcYEc9Z+W0GIf02W1+ci3yZ+ygc7Ng5DUXX7EodEl9Z
	q5YWl80WSsw7Bmi8JPe4H0b1cLthUwXe2bWp//l9Y
X-Received: by 2002:a05:6512:3e11:b0:5c3:6caf:669b with SMTP id
 2adb3069b0e04-5c36ed1bb94mr95297e87.8.1796210741054; Wed, 02 Dec 2026
 03:25:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com> <20261125-host_gicv5_fixes-v4-4-0469743c47d8@arm.com>
In-Reply-To: <20261125-host_gicv5_fixes-v4-4-0469743c47d8@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 11:25:04 +0000
X-Gmail-Original-Message-ID: <CA+EHjTy4K4szhmVegcpeY2P=udAvUW5e4E_oR1+1Fa6k7MAzcQ@mail.gmail.com>
X-Gm-Features: Aa3M54r_SRCC37Bi_l8UlKTcUuSpXn82WGnYquL365t37I8a21mVqSRKX89BO98
Message-ID: <CA+EHjTy4K4szhmVegcpeY2P=udAvUW5e4E_oR1+1Fa6k7MAzcQ@mail.gmail.com>
Subject: Re: [PATCH v4 04/13] irqchip/gic-v5: Serialise ITS invalidation commands
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Sashiko AI <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_032548_477001_02B0B7CC 
X-CRM114-Status: UNSURE (   9.84  )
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

On Wed, 25 Nov 2026 14:40:26 +0000, Sascha Bischoff
<sascha.bischoff@arm.com> wrote:
> The ITS uses the shared DIDR and EIDR registers to select the DeviceID
> and EventID to invalidate. Event invalidations for different IRQs can
> overlap, as can an event invalidation and a device invalidation. The
> per-IRQ descriptor lock does not serialise these commands, so
> concurrent writes can cause an invalidation to use the DeviceID or
> EventID set by another concurrent invalidation.
>
> Serialise the command register writes and STATUSR.IDLE polls for both
> invalidation paths with a per-ITS raw spinlock. Use atomic polling
> while holding the lock.
>
> Fixes: 57d72196dfc8 ("irqchip/gic-v5: Add GICv5 ITS support")
> Reported-by: Sashiko AI <sashiko-bot@kernel.org>
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

