Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29E2606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JyMjI2M1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocmIKpWM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t/wOGjMbtMPJKBfeUL/gVQaNL1U00TQsasfIR+3sDEA=; b=JyMjI2M1Ck01NiqjhWnqi5MV3J
	trlNtqHMwxbmgIjxAKbHP7NvGsen0yx4pL6fnj4ll5VyGBmc8cvOdg/A6NJuizQ7FprXZ3pJ1AIRz
	/2BUysLy1bV32sI+Pbtg0ZyH/rd5v9tlrU+OXYLu/bfDFBgoJI2rbg5L2iWCrl7JKog2RbwRseVKx
	q/JLKEWQfXXQyabx5Zwo/y8Ae8YhxlMgkY/hPnV4eJ7DSZPd1DJLdjfYpl4KBtgR2qV0UGanf2Yjm
	lV2YND4iT6pYSywZAzJZkynS4L81q1GfkXza/0wDTicqrUDSopn0azJEkGxusw3vc8kAkPad35wDW
	MvOUnU7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2aU-0000000ANvE-1Ujr;
	Tue, 08 Dec 2026 21:19:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2aU-0000000ANv7-07PR
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 21:19:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 67655430B9;
	Tue,  8 Dec 2026 21:19:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A7AC1F00936;
	Tue,  8 Dec 2026 21:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764741;
	bh=t/wOGjMbtMPJKBfeUL/gVQaNL1U00TQsasfIR+3sDEA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ocmIKpWM50XgdiVEVtJ06/XQ1wNopJVEvMJHUvy+3T1tKjguGA7uVNLwpKUD8nEy3
	 H4IjsPbw5C0q+BtS4zNHy0US3/ZKt7yI0/nG5zl6bpLHn8sEUkVz30Ovp8d2w8zTAt
	 A7UWm/TUvKVMGRqEpeBMLEoYZpvbGaRTZxwSrJZE9IKbUFh6+P49aoVYtOXvWXJ7IO
	 GQZMjIw8mktcaHc7qT1P7pyelBmv/GDlURJjE6LvIKkQdrFxPlddHUsfBHYPbKPgk9
	 gNwazNlY3Dt3g+1jEp+SK3AfBt/XWFw/D4EsZCLLlLxrLBIf+y+hCLiqOXIilttgPw
	 dznXNGuIDzFfg==
Date: Tue, 8 Dec 2026 15:18:59 -0600
From: Rob Herring <robh@kernel.org>
To: Michal Simek <michal.simek@amd.com>
Cc: linux-kernel@vger.kernel.org, monstr@monstr.eu, git@amd.com,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>,
	"moderated list:ARM/ZYNQ ARCHITECTURE" <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH] arm64: zynqmp: Disable DP for Kria SOM
Message-ID: <20261208211859.GA2561624-robh@kernel.org>
References: <ef31d389e963485d19ea5837d442ab0b1ac39b6a.1794574131.git.michal.simek@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ef31d389e963485d19ea5837d442ab0b1ac39b6a.1794574131.git.michal.simek@amd.com>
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 13, 2026 at 01:48:53PM +0100, Michal Simek wrote:
> DP is enabled via DT overlays and there is no need to have it enabled for
> SOM only. Schema validation also reports that phys/phy-names are required
> property which is not valid for SOM only DTs.

What about the ZC1751 DC4 which has the same warning?

Rob

