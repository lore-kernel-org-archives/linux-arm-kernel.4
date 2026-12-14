Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69C1606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 21:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TjyFIKEh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uwdLuY0a4XcrAfEJBRKuZdKmGW1x/cWXgOdDtu8fTho=; b=TjyFIKEhDVJWjw
	qd5+6UbAUliP7jYUDVRbZxgo0oxk+afszgiM1/deV5rdgHcgTpHyU7WNdVGA0axzcNC1plTa1NkH2
	KvgL3S8jF0gDtIsQUa1OVzYqbX4JcQ/Q+be6Xtr+ur15fqWTQ9FJKvraARskUp5JuBALDK0+SAnrx
	VxIgE7jxGqPqr8HFDvXc04ZRfqkX5e5ldhIIB/6shak9k0CgpOtrMNlm7Zn03CsJxFmuZjaro3Udz
	xKJqcDij0DNmzcz9Z1b6dbFdF8DbqnUd5OZpIpe3Hm4XaDIhGgn9WuQ9oD2m/cKY4UY7XLrXzQC3v
	MAHKnnvOz05E28DgA54Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDA7-00000008vOa-1sNu;
	Mon, 14 Dec 2026 21:00:47 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDA6-00000008vOU-1dgv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 21:00:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C108A406DB;
	Mon, 14 Dec 2026 21:00:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77D431F00936;
	Mon, 14 Dec 2026 21:00:42 +0000 (UTC)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
To: linux@roeck-us.net, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org, 
 rdunlap@infradead.org, nicolas.ferre@microchip.com, 
 linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Robert Marko <robert.marko@sartura.hr>
Cc: luka.perkov@sartura.hr
In-Reply-To: <20261111161619.232141-1-robert.marko@sartura.hr>
References: <20261111161619.232141-1-robert.marko@sartura.hr>
Subject: Re: (subset) [PATCH v3 1/4] dt-bindings: hwmon: fan-common: reject
 zero pulses per revolution
Message-Id: <179728204221.893413.4324310731118310056.b4-ty@tuxon.dev>
Date: Mon, 14 Dec 2026 23:00:42 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.13.0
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 11 Nov 2026 17:12:45 +0100, Robert Marko wrote:
> A fan sensor cannot produce zero tachometer pulses per revolution.
> Add a minimum of one to the shared fan schema so every user rejects
> this invalid value.

Applied, thanks!

[4/4] arm64: dts: microchip: lan969x: add fan controller
      https://git.kernel.org/at91/c/f1ac0d69c4a25dbe4eac162d6114faa5b620fe7f

Best regards,
-- 
Claudiu Beznea <claudiu.beznea@tuxon.dev>


