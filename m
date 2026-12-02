Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09099606A325
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ytT/AybM;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DgAbzvGW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9zWvVWwO2lnO6+Yld0FCJKrwz48U/TWIwRZE4M+FUd4=; b=ytT/AybMAm9xxWkIV0SHsHdbo7
	XdazTTQ1Jzs/bKgVvEYl9A898sQW6N+3uvwqJqI/TsJemEIlCPWGaMJg3T/d8zqPRBcC4GCqsmNwE
	jNpzL5y+t2rcTq/HOF1d6fzLuleGOowlFuMk/2jLxlAKh2LdYi2B0ggGxWESRARjJPycyZkFY3Fo/
	FSdZkq1pFCfF3M459ztIaymSYYS0YldSXkRVPiUcjmLonSrc/7X5QYU2pK8dWCfbTNp/YA/o+1uYW
	Wol/rc/seN3SOyV6PjZ+JxPnRc831Jsob9+nKUEOBegFwHOKp5bOUdrmFSQANt4X+SkSwSrm9K2t4
	3LyPG8Zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhYv-0000000B9kG-1Bq1;
	Wed, 02 Dec 2026 10:27:45 +0000
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhYs-0000000B9iI-35ab
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:27:44 +0000
Received: by mail-ej1-x636.google.com with SMTP id a640c23a62f3a-c515369b627so1467899866b.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 02:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796207261; x=1796812061; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9zWvVWwO2lnO6+Yld0FCJKrwz48U/TWIwRZE4M+FUd4=;
        b=DgAbzvGWlNES7n52qHmYEOc3i0DkMMMsjN09gY3XFdPPX9T4R3zIvedOtl+eg5LiMD
         aY9vbN9WSpxPgxjAlF8svgdugn2TvGjL9YNGlPnMeEJLA+1v0kf41OWvoVLKgOLBsUpE
         XjDsJQ4VrTm56wKA2C3KegPKv58hl7UR9a/Fb6CjMtrzVmSSojIqtD1dMioUP1j6Gc3Y
         JlTEm4RSRR/RlY26yXp9jSPJTdpAvm1eobVYr4VEDk4DZrx2sUmJ0nFsi4x7O0X77IZy
         MsOTBOyfv9IArifs7vn+ZDhk8Dm4kssO1CCrbcrRlFCtvlnPQ/ln8XTBgPF+BJIyF57K
         zKzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207261; x=1796812061;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9zWvVWwO2lnO6+Yld0FCJKrwz48U/TWIwRZE4M+FUd4=;
        b=fh1gQc2NULsOnIoqXAeqQmZDsDeYDYaWKGzl/Eyer2BvXqdwS9UqwIqFq486Awg4sh
         mnSnZqpZxDUjuZAYLFkuKINUxnykIQhXRV/1m8q+2Om4fbg/ZTb8e2qiNZi0f7/ZqB5p
         h/c5S75QaaASprshYDqbn0EjUpn6H/qbqw8jR48DegFckZW3WFqMcg+SBjB8vC4iBNVb
         h8qCDUGc+fbJE8TzMars3EHsOpybzio4oLCKD70+dxfbkKkndZtcqZDlk6fcGIpp/zyj
         RKE41hx7KHZZvveSBBdDAUUz/9VmSRuuxxrbRr1PUGDb3iYmuAEHPZxZw5dxlwGOph+I
         IvEw==
X-Forwarded-Encrypted: i=1; AL+hErHk80jmUObgC5qY0KIQp3JJuOaAjtd0Us/oUmbHWj/glD8IOQzSWyiEbby2+LB8UjzQnyKdPq4dwVL1Fzgd/97p@lists.infradead.org
X-Gm-Message-State: APuU4Z/s7ByeGRa40TYGcrws9bNMutd0m9G6CbH/jsbI73d/5PIh45J9
	qSqIJtfHwqlV8Y9OPuXufwTUjoJW0qb30ttsZqFOVfeGTkpL3hyrysS58NCIO6qfPw==
X-Gm-Gg: AZFdTZfJUzJfZqLaSvDsc/htEFSV5vrX7mMSq8PpcfxOpVxWNM8ZPFvX9zXVmB6MT2x
	uJouew9cvWK8dAOH+0uZoUy5m16gHI0kZXV6NuLGTp7CVJRWDowrtAFeCeaq53Ik6MMVpBGKbXm
	5b7JmX94cnQALq8Qh/UouS1+/3Y7GZdCUVRQmA30+ffQK+ih6qYQRKKxFybjc2ijYyqXtMGcG/k
	z0hmVl2Nt2hF0NGT2rVEiF6CsZfGskH4tiU/8gtZsI7iRbobQ9xk8BKNNCJbuO8ks35B1Y39r1+
	yw0wI05TtmLjOcUAeFBKs+R77d1CRev/a5sxo2AaoI+ZXBjimL68cu3xpxziuVCqXBtLqd72vru
	JynNt+yvn1C/t0S8YosBI3NxLpvm4pg43DjvuWX3ZzqSET8QMZZalw9V3TqNcggQzf6jAI/Dcy7
	3NCT/+ZgiFowugFHH5+3s966HmOxEEVK/H5WgfCPx7cjnH5QJ0ob8GOWkEQvY3WW/txHIRpZg5z
	LAPhyQbwg+UyaDX7yMEaDeVfddc0mZOulb1J7omVLz0KHwljVYpubqj589ZpVu9hJItqgHtLnaA
	Ycu/VWJWsO1gX48c3vwqyBYz66uS1HtKp4PqIDQ+scUWOQyimhf+S1jRfiJrmZviLgGj03mEbg6
	kzfzQjFMEdqsJv4RnMknP
X-Received: by 2002:a17:907:3e06:b0:c2e:2944:d6cb with SMTP id a640c23a62f3a-c513aace994mr3076101166b.13.1796207260353;
        Wed, 02 Dec 2026 02:27:40 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fc020sm15917011a12.25.2026.12.02.02.27.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:27:39 -0800 (PST)
Date: Wed, 2 Dec 2026 10:27:36 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com,
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com,
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com,
	qperret@google.com, weilin.chang@arm.com
Subject: Re: [PATCH v5 00/25] Huge mapping support for protected VMs
Message-ID: <aw_ymPRFNb-VTCvI@google.com>
References: <20261130155710.2371874-1-vdonnefort@google.com>
 <CA+EHjTze9eg3tArg7vPxJovjSWLrr+KCsgfee=TYRQPsCN4mrA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CA+EHjTze9eg3tArg7vPxJovjSWLrr+KCsgfee=TYRQPsCN4mrA@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_022742_791336_5D9F02D9 
X-CRM114-Status: GOOD (  15.82  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:33:50PM +0000, Fuad Tabba wrote:
> Hi Vincent,
> 
> On Mon, 30 Nov 2026 15:56:44 +0000, Vincent Donnefort
> <vdonnefort@google.com> wrote:
> > Currently, pKVM handles stage-2 mappings and ownership tracking strictly
> > at the PAGE_SIZE level. This series extends pKVM to support PMD_SIZE
> > block mappings, thereby enabling Transparent Huge Pages (THP) for
> > protected guests. hugetlbfs is currently unsupported as it does not
> > appear as swapbacked.
> 
> Tested on QEMU with CONFIG_NVHE_EL2_DEBUG, protected and non-protected
> guests, including a THP-backed protected guest that gets PMD mappings,
> which are split on share.
> 
> For the series:
> Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
> 
> With the patch 1 change, for patches 1-24 (until we figure out the
> Sashiko finding):
> Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
> 
> Cheers,
> /fuad

As always, thanks for reviewing!

-- 
Vincent

