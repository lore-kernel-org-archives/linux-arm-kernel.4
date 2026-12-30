Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD1B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 02:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ViNbT3Ar;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUNNyl7z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1TnMm5m+MC8z5KZDf4QuKV2JUPpGqahnUpo0tJwy+6g=; b=ViNbT3ArY2AZ7G
	q26nYhZ03s1uLhgDidCEv1NZ+7xfWy3lq+b+uW15FrPruKn6OTeMS+ekUU7R3LysWbbSBZD8i7rCA
	yAeuTD0DJKDlxYDoZYZEn6SyJ6c8I2n65EiYeQs1CLhMrbK+AmZVptQovEY7uOghMCYXW8oZVb2Bn
	XGevBHre1V7CRnjQUa5a/oeUy5IXtkjc7KSqyyAipJX9RN5hdkbtLuqPocaDTGX3jIk0D10dIK2JF
	749q4BK63adYwjOboNH2/LrSDc/GwsXn6mOFOCA5BslT8vAGbW0tjuXWGso7rGzxGEOR6wsDsto7V
	AD/rnZ+QUx9rRQhgFOkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijNL-00000004wOK-0pH4;
	Wed, 30 Dec 2026 02:25:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijNJ-00000004wOC-36gf
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 02:25:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E6CA460E8F;
	Wed, 30 Dec 2026 02:25:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42FE51F000D9;
	Wed, 30 Dec 2026 02:25:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798597512;
	bh=1TnMm5m+MC8z5KZDf4QuKV2JUPpGqahnUpo0tJwy+6g=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hUNNyl7zPula6vdlMsJuEXrv8XzhVgj9WtPse9kPqvdDnBhejcst/lkxjzqlh32sK
	 u/79L9jYDjMiOZi4pKvxQ7s24nzkCPtNCyWvi52BplLjp2ZS7mJs+iFmI/1JrGMfSC
	 L/2V7PJUDH1YkUfd3i7Y147dR1q5auGGQWULGZfdXSRrbY9NXTRKOvqH1c4OOI874I
	 FlWQyPsgk97zcc/CQ/iUAKLtfbA3d7mXPdJSQxaNKN9ngClPz3FZa2kbihMsAsKe9Y
	 FLT2V3RQuKnZ+D3Uea2e5q7GEXf/06dU2owwoJw6qvr5YS3Pm0nolyOiwycgOpQZO+
	 AhHwrfZAobFsA==
Date: Tue, 29 Dec 2026 18:25:11 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Zxyan Zhu <zxyan0222@gmail.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next] net: stmmac: enable hardware VLAN insertion
 for TSO on newer cores
Message-ID: <20261229182511.4eb2274a@kernel.org>
In-Reply-To: <20261223063920.378313-1-zxyan0222@gmail.com>
References: <20261223063920.378313-1-zxyan0222@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 14:39:20 +0800 Zxyan Zhu wrote:
> Since commit 3f6a6eb9ef21 ("net: stmmac: move TSO VLAN tag insertion to
> core code") the driver always falls back to software VLAN tag insertion
> for TSO skbs: with the tag left to hardware, segments produced from
> non-first transmit descriptors lose the tag.

net-next is closed, please resend in a week
-- 
pw-bot: defer

