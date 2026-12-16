Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD586606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 22:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bHddIS3e;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KlRfXXkU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/xXgyExm1dedJNSGxKE8JEMO1UVS5n7rVNFcFgnquYQ=; b=bHddIS3e/7Y9UG
	nTGjpHQvqzo823+c0tSY1i2Bvvq/MP2wLWHs+g4fhA5P8nVHWFuFDiLrloVimma7188pKfMTNyF/8
	2lUawV4zF3kfC0UqQPJzwAQQi7E1wUre6+kh+2IczxIMLtdfOvguruvUOYHjnwYIOYRXZi3udTBkw
	rV1YnqTX0trt8WIr+EFeYT9UOtACxCxuGR8qf00VNkZAdrSbxbIVlwoXQLAlaxo7LlDrsTd89nR8s
	XKFRodhlwD6nDLEFMi2RPin0ZxfETWNknP0KYXEDnYCX5UfRONwKUXkrom8dH8QhXIRTPso/QSWTv
	Dlb5RrPoFj9zPcqxNgUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdxiI-0000000FJNU-3iuN;
	Wed, 16 Dec 2026 22:43:10 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdxiH-0000000FJN4-37Tr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 22:43:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D90A46180E;
	Wed, 16 Dec 2026 22:43:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18B9F1F00936;
	Wed, 16 Dec 2026 22:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460988;
	bh=/xXgyExm1dedJNSGxKE8JEMO1UVS5n7rVNFcFgnquYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KlRfXXkUXhZtMGT94HI6QidhGprpz3yZMU/NdG5ji0akOfJjn0ThpA9C7+WQR0LSR
	 hAopVRXgqPucr6pB5Q8mGTn61t0EydxNZeMbQco6S/ZeHNSbcKGPBAvvg+o0rgJAxR
	 au+ZUf1DSk8mQO/z22vo3F2IICqzUsyJpUHyfuP8nEXTENKzVsNdXTEorIwH4yNYCi
	 uskbRTdmyH5o0XqUBxTORC6gzw/LrPUH4sXeSdaahhl9pCUAWtVOPEKVS7FYvLoRQE
	 7UZOGH2jWQ85shvkv/tToNXG+EMpm9ydsUJUTIsDuMebIfiz6Zbv8XmOCoMfmAubcx
	 /oUfMocXpJdMg==
From: Danilo Krummrich <dakr@kernel.org>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	driver-core@lists.linux.dev,
	Geert Uytterhoeven <geert@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] driver core: Fix a couple of bugs for sync_state
Date: Wed, 16 Dec 2026 23:43:03 +0100
Message-ID: <20261216224303.3775581-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  9 Dec 2026 14:25:23 +0100, Ulf Hansson wrote:
> [PATCH 0/2] driver core: Fix a couple of bugs for sync_state

Applied, thanks!

  Branch: driver-core-testing
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[2/2] driver core: Fix use-after-free for devs in the deferred_sync list
      commit: 38069010dab4
[1/2] driver core: Fix race between sync_list flush and driver cleanup
      commit: f5cbf7b4fdcb

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are in the driver-core-testing branch and will be promoted to
driver-core-next after validation.

