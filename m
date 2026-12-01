Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0271D606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 23:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QSsQ8w0I;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHl12WPn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b4qANDqHnQUbN4HxlJf+UgbacVjRCMOAJLQBlogjlqk=; b=QSsQ8w0I3apYP/QWvXf+vImi/s
	03rslLC2H94M3vW4Pm8LOTpvpOgYBkVP54KVRwJKMUPmOqAa470d6ERJaiGEPS2MhDe1J5/FCL98S
	qWcQt4icRZGP1y5z68PtxAyh6Oxtourr4bfpU+GEqRUBNKFFhzTChmjA/ObBzJaSddmYXayPtFaf6
	uff3p+xGWCAAmLSbhy/Ru54Rtl56773YOL8S7KI2JCs7FtMlUgCJxtzBYFP5XgGIBMdLXo177RL8m
	NinpzFE4rl0QLPvh5v4oA5k3OjyhFYsNV7W8v062pivuydgtwfDaje40KpshzX0L7mVOoHSmR9+s/
	/N1m/DPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYX4O-00000009d20-0vkL;
	Tue, 01 Dec 2026 23:15:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYX4M-00000009d1o-3BH5
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 23:15:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E7C35611FF;
	Tue,  1 Dec 2026 23:15:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5AAB1F000C1;
	Tue,  1 Dec 2026 23:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796166929;
	bh=b4qANDqHnQUbN4HxlJf+UgbacVjRCMOAJLQBlogjlqk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GHl12WPnUkco4O9hRrEMVPfNzIb573RhRAq2wI+tYZB/vteiXA0YNv0fAGnmaYxlf
	 2XeUpy+JTXBTqkz5piurcrmIIR6IbtixMMVGVKvFwNDQsurWRMRlvBrTdBFDt2ECr0
	 ESDlGQgYnKWQznrnRa5fL8c7WUPdFyz1kngvRK84aZVFQCtzS9m180Zl5X8OOJmuha
	 ciqGSHH6DrldfR9F5XBNV8yDxSCA59lx3IVxNa262QMOJ5a9wTpcjoxTg2xPCqOuSh
	 tNrE6VVm7iepBIkcipc8ESpSpBjmMpd4iUP6BMYhfC9E7pzU/qPWujFQyf1DT3IEmC
	 xdSUIFxk/RYog==
Date: Tue, 1 Dec 2026 17:15:21 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Michael Reeves <michael.reeves077@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, Sven Peter <sven@kernel.org>,
	linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@kernel.org>,
	Neal Gompa <neal@gompa.dev>, Lee Jones <lee@kernel.org>,
	mfd@lists.linux.dev, Sasha Finkelstein <k@chaosmail.tech>,
	Conor Dooley <conor+dt@kernel.org>, asahi@lists.linux.dev,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Janne Grunau <j@jannau.net>, Abel Vesa <abelvesa@kernel.org>,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 2/4] dt-bindings: mfd: apple,smc: Add t8122-smc compatible
Message-ID: <179616692071.526034.6276712327130238682.robh@kernel.org>
References: <20261121-t8122-smc-dt-v1-0-898f3f5d6228@gmail.com>
 <20261121-t8122-smc-dt-v1-2-898f3f5d6228@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261121-t8122-smc-dt-v1-2-898f3f5d6228@gmail.com>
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


On Sat, 21 Nov 2026 08:34:16 +0000, Michael Reeves wrote:
> From: Janne Grunau <j@jannau.net>
> 
> Add the apple,t8122-smc compatible for the System Management Controller
> on the Apple M3 (T8122) SoC, which is compatible with apple,t8103-smc.
> 
> Signed-off-by: Janne Grunau <j@jannau.net>
> Signed-off-by: Michael Reeves <michael.reeves077@gmail.com>
> ---
>  Documentation/devicetree/bindings/mfd/apple,smc.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


