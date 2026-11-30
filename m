Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EC3606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 21:34:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C45xE2cO;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GNN1M5Za
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pZ9vNw+0dfEEvYa+zGNy7zcLly0fqvBq6arPZNRoaio=; b=C45xE2cOEN1PNPc/V4DGFZL790
	Wv2R7jae0VaBY/4qxQdPEhunpyQ8IsXUJSwJA+elNnlRfsG5omOxnqM6GJB6DRhSY7cXrD+tXR6jU
	V3SSydywLYvS8Jkad+xMkOE6B7Qu+m6MF4PcBBXZAM/CnckaWoaUIcP3Fv3+ssm4khj3ZZi28LcsE
	cZFXViLdGh0T38ci5C4VnezCGihy915by2uoqsUg2cDA2SnnGaexpzdREdTyjEIa7vabazZPsbU5b
	Ete2CJHjCGRr/gyh9WAf/V6vUyKILG6u6uSBEbAxY7zVd9DWAZNXUgndLDarHCTuGLTnr+1SWG9eu
	SS4R2VOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY917-00000005spN-0yOk;
	Mon, 30 Nov 2026 21:34:33 +0000
Received: from out-10.mta1.migadu.com ([2001:41d0:203:375::a] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY914-00000005sox-1VhT
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:34:31 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=pZ9vNw+0dfEEvYa+zGNy7zcLly0fqvBq6arPZNRoaio=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796074468; v=1; x=1796679268;
 b=GNN1M5ZaWH4IJZA0v8kD+ZujX0A7FAfNamNIptM+KuIWMO+5F7psAG9PBHYc1WUx0tsUa+tu
 Y/Mawzf6qAP1/YBvabgax5SQs6hwvvYaq3J19Ur8wBJ+hJYwqpHEN2Q8MOMxfqVLB9wFe72kVgi
 yn63AL2N+L8ADjEx2Q5jIW8g=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 38d8cd91f31e1e31;
	Mon, 30 Nov 2026 21:34:28 +0000
X-Mizu-Trace-ID: 38d8cd91f31e1e31
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso63443e87.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:34:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGzMFwxZ4Sfv77+oA+sQzE9NRG+FFFvbt8pGu0NlpJ2dWGEZTJRkWelFUJXztsCbHrANSZXLQOY46NWJR/8+3T3@lists.infradead.org
X-Gm-Message-State: APuU4Z/UCmYm2/wDW8ByYOHM9BA87lCvYb7S8cFWjJXnsu64wMI5Z2Wm
	aHt1+rAnTWCqDrj115Gw2VNZLTFyVrwbRzrl1Mr05wTOdp05YOydQzqNVkbyxpJfEnc6R2kyATg
	keLzgI1xjUKC2zB+Doq9pXLk7g2t9xeOb7+FsdHsl
X-Received: by 2002:a05:6512:b08:b0:5c1:26d6:ef64 with SMTP id
 2adb3069b0e04-5c1fbb63d55mr1136463e87.13.1796074466848; Mon, 30 Nov 2026
 13:34:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com>
In-Reply-To: <20261130155710.2371874-1-vdonnefort@google.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 30 Nov 2026 21:33:50 +0000
X-Gmail-Original-Message-ID: <CA+EHjTze9eg3tArg7vPxJovjSWLrr+KCsgfee=TYRQPsCN4mrA@mail.gmail.com>
X-Gm-Features: Aa3M54q0UV2rWgIAzW6NJ_juxAmLt9wlh5XU_TYF6xDtyE2V7vKWe0PpqxxAbNc
Message-ID: <CA+EHjTze9eg3tArg7vPxJovjSWLrr+KCsgfee=TYRQPsCN4mrA@mail.gmail.com>
Subject: Re: [PATCH v5 00/25] Huge mapping support for protected VMs
To: Vincent Donnefort <vdonnefort@google.com>
Cc: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com, 
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com, 
	qperret@google.com, weilin.chang@arm.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_133430_669365_A4A8561B 
X-CRM114-Status: UNSURE (   8.80  )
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

Hi Vincent,

On Mon, 30 Nov 2026 15:56:44 +0000, Vincent Donnefort
<vdonnefort@google.com> wrote:
> Currently, pKVM handles stage-2 mappings and ownership tracking strictly
> at the PAGE_SIZE level. This series extends pKVM to support PMD_SIZE
> block mappings, thereby enabling Transparent Huge Pages (THP) for
> protected guests. hugetlbfs is currently unsupported as it does not
> appear as swapbacked.

Tested on QEMU with CONFIG_NVHE_EL2_DEBUG, protected and non-protected
guests, including a THP-backed protected guest that gets PMD mappings,
which are split on share.

For the series:
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>

With the patch 1 change, for patches 1-24 (until we figure out the
Sashiko finding):
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

