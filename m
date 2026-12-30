Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62926606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 20:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RK+Zu2z6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KI/E5GbY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JNyiJ+AuoihuK/ORsbDmrJkRudJjTpAnNL5B8hQ4egA=; b=RK+Zu2z6FMAf+I
	pWg+lqCAcclMTXpzBuAj7EbpPbEHBkRXs49bcz8nk0Sy7p6eKlA4WV+uzuNyUhHBlGsbbk+k3riMn
	BhwA/dq/Z3ZMfx/D3XpRfe8E9aKjerHWlCLE5EXs7BFlTjXpWlRrCm4kT7ZndE6HyYDsB9Sb5wW/a
	/ch/ampWbXYW1Z1byj9AVFNtGkKdHWcD7ND4LAX4LajjfsthYQ5YrvRMgoixEhPcKQ7i/RGt+pJfQ
	KVWMlGJb4WSiRh5TDJtWcolxeuoq2RLwGNsHLhu9Dkmsl9n3kTRgTy3WlMJ+GjdLgOTQo42NRObMk
	7SCy3ePZpzjbi6/XvFSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj0Y4-00000006OSG-1mku;
	Wed, 30 Dec 2026 20:45:28 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj0Y3-00000006OS6-0Abc
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 20:45:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 504B241F44;
	Wed, 30 Dec 2026 20:45:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5AA81F000DB;
	Wed, 30 Dec 2026 20:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663526;
	bh=JNyiJ+AuoihuK/ORsbDmrJkRudJjTpAnNL5B8hQ4egA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KI/E5GbYn9vgLxwOvZZxEGc0Niq9Hh3pgbg3ZZuNYVZY04TmaPHAw94lL2kiY8vqY
	 x/QgYhlM4XBJHtVWxn19BTZ/wI7QZNwagB94vFCRuaRIiaeQW72EiwV63+a9g7cFWj
	 eTpvWeUlJMGC/5fv2HQ7oxrmuQtIfztTcRDdffoB+Kc9H66mqm2QhJJkbsyEV2AjLh
	 dB5Er6Dl3ZFDLmnWKMfDXSkExJPPRC03po53zKbuzeBdHsNUMYru2njcqWw0SfwV3d
	 UGrIPknkQBzjlH4xw0HU6joIWx41VSsMyxIYKY0+O+aJUt3TfAHjL2ETbA4lQTvxM0
	 OIV/o7qj2QIeQ==
From: Sasha Levin <sashal@kernel.org>
To: Jay Wang <wanjay@amazon.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Will Deacon <will@kernel.org>,
	Mostafa Saleh <smostafa@google.com>,
	Pranjal Shrivastava <praan@google.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Joerg Roedel <joro@8bytes.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.18.y] iommu/arm-smmu-v3: Handle ARM erratum for CONT under invalidation with SVA
Date: Wed, 30 Dec 2026 15:44:52 -0500
Message-ID: <2026-12-30-1-daily-reply-0020@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229223028.15486-1-wanjay@amazon.com>
References: <20261229223028.15486-1-wanjay@amazon.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 10:30:28PM +0000, Jay Wang wrote:
> [ Upstream commit 84c6089a365ff5547f9ea30cb407dc5fe3124fd3 ]

Queued for 6.18, thanks.

-- 
Thanks,
Sasha

