Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43B9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Yg9WSkH;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DYBl6LM/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HsO4Gh4lU2zRajg7GBmtU9ye/uP5NfXm8dBPz/knwFM=; b=0Yg9WSkHdXIndOqwvwSet40/pi
	o77lehB4BqzhdEYFFlpWQH1ONK0sYc/6Y1eBToCZGMrFf8+8xj/HmAOlSkv18HWsDuOe6s6A9okj2
	mdJCfq66JSufHJwupSlf0hJNriOVYDWPEq9IahEbC4ivnX7IlDglKgv2wpFAkJgogJ2v5rT4gZo+f
	Gk1D3LdJyFtY9ow6GIg4mSpYNpGiraaIpOikjG2aLZs9WEKshKL7kO/iwhbKNNCJdwG/eWr/030zd
	0/DF3j90qaqmufJJzziJURgxogKDk0tYv8DKTEVDP8nrM+Dg2B14veoVUHZXAbTK3pCqT+iRFsEa6
	g33RarCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYis5-0000000BMda-2zvM;
	Wed, 02 Dec 2026 11:51:37 +0000
Received: from out-54.mta0.migadu.com ([2001:41d0:1004:224b::36] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYis1-0000000BMcW-34n0
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 11:51:37 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=HsO4Gh4lU2zRajg7GBmtU9ye/uP5NfXm8dBPz/knwFM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796212291; v=1; x=1796817091;
 b=DYBl6LM/OiUGr+cgAaB+hWjFzju3cDihvJ0LYogvMKgcUE/SD2HLFE35msv74hNWt5WU46nK
 eZu6c0rw4F79fCJpwLu70m1zkFhxPt1N2E+giRbOSGAIah9JszFGCqxU7xBhea9wYChuS6wBrHb
 tpq6mjUWnMQLj6zgPCzAxk+A=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id fe7064f66b4ac77b;
	Wed, 02 Dec 2026 11:51:31 +0000
X-Mizu-Trace-ID: fe7064f66b4ac77b
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso4093e87.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 03:51:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErExS02MqFIOg5rpwt8RwZjqCLEqJdY49m8SO05QuHQADa0m4bInymjGozghmicUEumjCGyieiArJzqQH/F9pX/p@lists.infradead.org
X-Gm-Message-State: APuU4Z9NQl9V7XDWVDh+kKNNPzUtLpyGu+HXLrxmFOFd63x8wXvzKn68
	uUqWP2/XQgmNjWDHXLuugMvwUY++po3zEmsUKYthUP2MO9O3MhaNOgg+Z9mr1ZInw7nipl197gM
	9+J2UiXZLKFvAKx2ZECP6cVUaWl8+1NEE6j3cMkxJ
X-Received: by 2002:a05:6512:1110:b0:5c1:26d6:ef64 with SMTP id
 2adb3069b0e04-5c36ee58b81mr101869e87.13.1796212286094; Wed, 02 Dec 2026
 03:51:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com> <20261125-host_gicv5_fixes-v4-5-0469743c47d8@arm.com>
In-Reply-To: <20261125-host_gicv5_fixes-v4-5-0469743c47d8@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 11:50:49 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyd5KA-HBXDnUJoYRys8TrnepKCO1oj7thpCJswBauq=g@mail.gmail.com>
X-Gm-Features: Aa3M54qkllz9qT7GNB94oiqfriTr8XThv_KQ8B_KZkny0TpzpT-zsW9B-bS2rLg
Message-ID: <CA+EHjTyd5KA-HBXDnUJoYRys8TrnepKCO1oj7thpCJswBauq=g@mail.gmail.com>
Subject: Re: [PATCH v4 05/13] irqchip/gic-v5: Use linear DT and ITT when L2
 covers all IDs
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_035134_862801_202CE070 
X-CRM114-Status: UNSURE (   9.79  )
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
> The DT and ITT level selector incorrectly chooses a two-level table
> when the selected L2 table has exactly enough entries to cover the
> full ID space. There are no L1 index bits in this case. ITT allocation
> correctly rejects the layout and device registration fails; the DT
> path instead allocates an unnecessary one-entry L1 table.
>
> Select a linear DT or ITT when the L2 width equals the ID width.
>
> Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

