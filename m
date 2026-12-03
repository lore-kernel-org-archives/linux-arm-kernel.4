Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BB6606A6A2
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BINIXn8s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=LCZ7YmK0;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qVDokwe6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OVwn5p3Lj7z0cZizkRCI4ywZcNLrOuWNdQd6yykwmMU=; b=BINIXn8saHEGwaTTUn/jZGh6fQ
	JjOhBU3sTgnYQFneGP86MWjhK/P5aI/9ZsxtQUN/vnOX5dV8Dj+NvhgDFtbatM5q6ibs8SwT0W9VL
	lP6lEVHhcLIammkdjqn9uzfF9P7oUU11q5j3O+dlbuzGavtEKISMQVuacESE/WKxEjFTq4m9NGP+A
	FzWyLYGGMXatzZ4yqAShR2ELf23BW/2ere3+6wVOHoEDE9gohpBGJi4+tmFjCB3xOSKHnjEatqlC4
	ZZey43Fzk+71qhvIvHU0Q7Na2IHdnQ8e7Qy5tS3RBH2CleHW+E90/u1CnHjFM6M53TT9pZo5lOjbF
	FgrEStdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCTW-0000000Fo1E-2WxB;
	Thu, 03 Dec 2026 19:28:14 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCTT-0000000Fo0n-1Fnd
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:28:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:Subject:Message-ID:
	Date:From:In-Reply-To:References:MIME-Version:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=OVwn5p3Lj7z0cZizkRCI4ywZcNLrOuWNdQd6yykwmMU=; b=LCZ7YmK00aQLNv6Mc2CRyqMtnk
	sX81l1W5N2ZuB94jDIwhCrWkXD7s2mfvb7nKbQRmoM/1rxcYOuEoR55/k/+upbR8RTBSlqnIQQEZy
	AepQca1sHJxusI2uSwsriifyOoVr+eF9TsHud6Q+ThvEczktI/9Jswc0gHlZfQGBdagMEmEUuinY1
	7sZa2BltLXcS9l2wGQAuw8GEtUiPbuHhDGXwsuokyZ8vt43m47nuqB/dE+qOSEphFiXK/EDDfdqZa
	BFbilcObpVNnU7hh8hbX2DB5FahMxWMOCaI5wL0g5A0dqAi3hYT1WTfBRnPa47f8H4z+3WiFGc2ok
	Yz/gYgaQ==;
Received: from out-253.mta1.migadu.com ([2001:41d0:203:375::fd] helo=mta1.migadu.com)
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCTQ-0000000DcGX-11bh
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:28:09 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=OVwn5p3Lj7z0cZizkRCI4ywZcNLrOuWNdQd6yykwmMU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796326083; v=1; x=1796930883;
 b=qVDokwe6uhKxVI5K3RM/sgZdieJYBtn3xENWiu6qmNqj+InalEo/axgCgaWHwhir1XALRKGK
 4bjfcn3tNsrYDYMQpdPQKQvL3VxAxVGmbzw1ZnZxPhfm0SasbFT57dxxZBz1oVkEdSDah15Uw1d
 yMTWe3IFQQXzn3ORgqgxl7XM=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id ca0aab6987ef0123;
	Thu, 03 Dec 2026 19:28:03 +0000
X-Mizu-Trace-ID: ca0aab6987ef0123
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso1253e87.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 11:27:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGeUq53rlWNn6SvB2HExBjPv3BpPxjiWZnJynnIKN3mWNRx2At5MrFLXsl3xCkMo4b/2l0xcpmmRYK5IBcl1uJQ@lists.infradead.org
X-Gm-Message-State: APuU4Z92VlhHHcjHVNHwH+n+C9i+ezjg8ack6AcdmrMaNFSgKZnaXLEs
	/nhEYDUWRc9+sF1bbfsy3WpUrXDJTxLFP2MexDZHMG3Nv6C2gjh+070WViGUDAShTbGbAvqeykF
	fKyWjSPWaTaUEV9B1KZhmxg9Zf03Yjq2wg5vsMEM0
X-Received: by 2002:a05:6512:124c:b0:5c1:5bc5:f373 with SMTP id
 2adb3069b0e04-5c384af5658mr8090e87.15.1796326078877; Thu, 03 Dec 2026
 11:27:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203115209.1690207-1-vdonnefort@google.com>
In-Reply-To: <20261203115209.1690207-1-vdonnefort@google.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 3 Dec 2026 19:27:22 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwrWLOXOxhvKT7TKggLc226O6XgEsU3ykSerOjGLg=oOg@mail.gmail.com>
X-Gm-Features: Aa3M54ryV3hSNnbVi-usDc1zF4xmZHyh-OwmhTOdFmTjXkOs9Fcc9InA7FXD7L0
Message-ID: <CA+EHjTwrWLOXOxhvKT7TKggLc226O6XgEsU3ykSerOjGLg=oOg@mail.gmail.com>
Subject: Re: [PATCH v6 00/24] Huge mapping support for protected VMs
To: Vincent Donnefort <vdonnefort@google.com>
Cc: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com, 
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com, 
	qperret@google.com, weilin.chang@arm.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_192808_384626_F3BFBF8E 
X-CRM114-Status: UNSURE (   8.51  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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

On Thu, 03 Dec 2026 11:51:45 +0000, Vincent Donnefort
<vdonnefort@google.com> wrote:
> Currently, pKVM handles stage-2 mappings and ownership tracking strictly
> at the PAGE_SIZE level. This series extends pKVM to support PMD_SIZE
> block mappings, thereby enabling Transparent Huge Pages (THP) for
> protected guests. hugetlbfs is currently unsupported as it does not
> appear as swapbacked.

Tested on QEMU with CONFIG_NVHE_EL2_DEBUG, protected and non-protected
guests, including a THP-backed protected guest that gets PMD mappings,
and one with a low RLIMIT_MEMLOCK that falls back to PAGE_SIZE.

For the series:
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

