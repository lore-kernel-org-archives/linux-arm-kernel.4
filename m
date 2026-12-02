Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D100A606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 14:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4klDnVqN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VwsAg3Uq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cuWeO856cOBB1DWrzQIcjeQljTLFtFfu390av7BbEmE=; b=4klDnVqNqQ1RdAVERFl8e3E5Gy
	6YhFg8ZNT9I8U1NiFpI0QPiC52t8dTWt+hF7IEqwsDP3HQmNZPd5jQrJeklYaaDhV+i9GOYYYr4uS
	2gcwTsJDhzAOzVB5RLzk+NhvXUnzquNxxYaLw609Gg4rbKR3pyu1ylXUBy4YmUl+tv8jNHFEbccAO
	AKNc+hIcBtsRChjt1uw36QWU+pJd3mKkC2vZveUsMYF/0ahRblUxYtzKGCpFOhpeKHxuTR1waPQVX
	h4FYvE4JX51Eef9ckzjUA1gEoXwAdDJQV79Z04rA9vJCI36WBJR+GL9Zg/vgA5ZjwHwnYyWc8d+DQ
	VQEgN2Iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYljP-0000000BozZ-2ONB;
	Wed, 02 Dec 2026 14:54:51 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYljN-0000000BozG-0UfR
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 14:54:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DBF5043755;
	Wed,  2 Dec 2026 14:54:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D2C51F0093B;
	Wed,  2 Dec 2026 14:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223288;
	bh=cuWeO856cOBB1DWrzQIcjeQljTLFtFfu390av7BbEmE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VwsAg3UqZ6QdLE5z1T1PfAhq/8Zwq3yNJvrpREjFUzMUWuev4CvUixBrSsZ5eIUuQ
	 KuPbC+NmfKcTuIc9twaTkUWg1knxhXcDmTl9TY0vqsomCkKHkChdDMPrkROejawxgu
	 rV2wb0D8XQg8WZeE3L9sbeGQghy9Lt2DUJGHr/DdOQ59lkwS072TFQDnHpqpK5ziCr
	 u5Vqad9pUsEFuIoSJuIQxcY455U3/khi7LhDGhIfNhf2IUiKX8yV1BpeZDMvzjXKxO
	 olEs7o2l8GbOcQi/J8+vwT5R8gC8+KddopdSN6OhDUa73WcqUKIIaOafQQYxPo/Cwd
	 l9g/AX9UJ66QQ==
Date: Wed, 2 Dec 2026 08:54:46 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Hector Martin <marcan@marcan.st>, Neal Gompa <neal@gompa.dev>,
	linux-pm@vger.kernel.org, Janne Grunau <j@jannau.net>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Sven Peter <sven@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/5] dt-bindings: cpufreq: apple,cluster-cpufreq: Add
 M3 family compatibles
Message-ID: <179622328574.2469678.11948916806063137497.robh@kernel.org>
References: <20261122-m3-cpufreq-opp-v2-0-3c19963f55ee@gmail.com>
 <20261122-m3-cpufreq-opp-v2-1-3c19963f55ee@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261122-m3-cpufreq-opp-v2-1-3c19963f55ee@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 22 Nov 2026 00:18:22 +0000, Michael Reeves wrote:
> Add compatible strings for the Apple M3 family cluster cpufreq
> controllers:
> 
> - apple,t8122-cluster-cpufreq (M3)
> - apple,t6030-cluster-cpufreq (M3 Pro)
> - apple,t6031-cluster-cpufreq (M3 Max / M3 Ultra)
> 
> All three are compatible with the M2 (T8112) cluster cpufreq controller
> and fall back to "apple,t8112-cluster-cpufreq".
> 
> Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>
> ---
>  .../devicetree/bindings/cpufreq/apple,cluster-cpufreq.yaml          | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


