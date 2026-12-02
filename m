Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AA2606A330
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 19:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hKnwfKlO;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aJkLYAqx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jS4/YZazaEEtgNDlZRE+wVf6LJHEbfl3hEmHrmQMmtw=; b=hKnwfKlOrLsTy5
	nbvmsP18OdB0+OpKFvVNy6SLLxlMhleNLCVuyStfVweyXYzo0ZjpvC0Yc3Hvqz1tfIhE9v5zPjstD
	GCfdO65C2NohKYDWs2RJ2lyPbq4YuZyG75b1SPyJ5GXDwXyEvrODPj7CvcJHEDC8udYFqfb3aZloS
	DN1SU8PYxhom36imh6LRC1ZN8ZxjiOr/i/mCFU8KRWSOA0ThcKfe1X+Yp9kw12f817FeXKHud1AU4
	o7S3EJNWvzOJFyCyJqGvkIiWTtaJz2FLUG5NKpRAAvG4Kak5b3RcNVdlo7o66CrAN3pZvQBgFXU5t
	Q8760wIgtrz7dP+gkpXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpca-0000000CbDb-2cb8;
	Wed, 02 Dec 2026 19:04:04 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYpcV-0000000CbCs-3v6v
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 19:04:02 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c516a574bffso1179399866b.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 11:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796238237; x=1796843037; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jS4/YZazaEEtgNDlZRE+wVf6LJHEbfl3hEmHrmQMmtw=;
        b=aJkLYAqxKTBdjEOkFH7IFqd/mW+DbEgEw4QU2FHmGzHHoLRrLZyW3eGOJQMSxlwGVF
         +5M0qvvgaDcNwu0GyZy0ZE2eNPozZ/07UxCzjJGldCmuXcxWhugtg5EE7CNuFq+RuXpx
         FFEyswAvFVFUSfZyvrAPZO92db1Fe2be/lE23TsU6m+SjeBSfQqSdtJwjgDrgTS2ULyO
         hccMXvmGc19r/1J8mA8+kcvdAV7f9zI3OYB+3bFgwBLjuUx/9VD4WY+vCnRWn2JZztnX
         wV0oadtp7ejM80MHmYGm0VTQK3T3lJgk9NiH++Dfhol+VFVefjwxVepa2hXiwReR08DV
         86Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238237; x=1796843037;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jS4/YZazaEEtgNDlZRE+wVf6LJHEbfl3hEmHrmQMmtw=;
        b=BP0cUSPKeFLpvSvO2rA7aAC2B4R7752aB2LOLO2UcY6fptMrL3AIrg5EsD+nuee2+z
         eqIvXZ0u/GkWQb/25g2ZTp3YCokmhI38i5NK3NhWK21u7gHyqklBrFucMxD1vCuse8HP
         dP1Edwj6mHOM8WkrIw7EFv6cSst0+N6QgPPYLqpz8yI0qaGsrwhJUQP6bva+2JTVA2ee
         lbi1kOCn3D03dQanuBOv6lhE53Bu1Ysgn2EhVL8Is7bUnfOvu73xvYIOG2GwDeSgeXaY
         BVB3MpavH8EmTw0G/I2rvh/rVpKqZnxWTN7hTQdfIf/veeyB5tXg232gz8Bs0TbOiIia
         xwNw==
X-Forwarded-Encrypted: i=1; AL+hErEp4ccLk1Z2FHjZYe+VM3RcjWzvHqT9DXIfB8FN2kYykyqqfxwxjn/YzhSZXYHDrBik5IWL8mkwF0JPm6STOdw+@lists.infradead.org
X-Gm-Message-State: APuU4Z9xHLQErSnVraNs9piufSEGBmU8uSeKdOzksNcJmvwNGe2cX46F
	uG3qStxfi+QF/l7Fg390g0pvDbxuIk/eq4xT1uEfC225VTQwgXIkdZvuNejk53gFkiOEeJa/eO3
	J4AVY
X-Gm-Gg: AZFdTZe51ygvdxlb4XOkgXbOT21E0OwJADbERpe5NrcoRBrSXDz7PrtteVSnBAbZ7rY
	JCGIptwB5inyn+EJGS+zHLXuhFUu/LWFgfrrwxh561t398tgP+c1Paa1ZckI0ev+YRM12sZhrjq
	2D+jnSmnZxX4KQQtq6tED6ijpj4JE0QN+BTDTWoDxGVlvZa2addvnOX3c/bLzYaYZOi+F0O3F6B
	vbibYVy1j1bjaS8bkMBdBu5Od0z32B5J0AYGrByFDRKCYWbTcn0lOae2hX6ii4Naa+6uP/hUF3b
	xIWF4TdnrrR0hHDVAt25PQie3HHezdrHPLccKB4y+7hHmwAXEGdKheuiBFihS8a7PDbNySJjyKW
	WfACSILSecJHKuHyrTkKlYB5BMeqneV5g+h8mylzYoEzTQkazfTy/l7Vat3gJLyW2TjKsWfMWwm
	jdTZHmsJILmQl5p2xn8JJVq3hcGohE3WQDMC9AL7uMPWpoQEIzJi7i2m38ZC+MxLU5f7AWZBUFM
	mSLNs1Gqoz95gudkB6Ff3YK9bofV6cA0bqaEiwoJVca3js3edPOiWBfz6mF0dX7GVaT3eOhHeK5
	oB7KuKtTBgs8RbLnw//FW7MCu/eIa8fuw06RnHcxu/bOpDj5SWCa4vByXFm9UI0InlExWg==
X-Received: by 2002:a17:906:88d:b0:c49:91a9:c7e4 with SMTP id a640c23a62f3a-c513ab0430amr2323916966b.27.1796238236837;
        Wed, 02 Dec 2026 11:03:56 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1369261966b.53.2026.12.02.11.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:03:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 05/10] clk: rockchip: cpu: Allocate rate_table before
 registering notifier
From: Jerome Brunet <jbrunet@baylibre.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Thomas Abraham <thomas.ab@samsung.com>, 
 Doug Anderson <dianders@chromium.org>, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261130145138.GB90630@joneslee-mac.roam.internal>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-6-lee@kernel.org>
 <mv1weFx4Tu6q87HJMrFzKA@sntech.de>
 <20261130145138.GB90630@joneslee-mac.roam.internal>
Date: Wed, 02 Dec 2026 20:03:48 +0100
Message-Id: <179623822878.3767986.14190863098513127419.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=889; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=rbwLqRBFMNU7bcPH6+54Ny9ZEAnfGMh8E4lR+27hYKA=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkC2VPtgiNfTlbLP5Qp0Cn85k1zrqHAkZcObgZBldv/v
 Eze/vpvRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACZyhYORYUWm0sEf+uf0Dep7
 vmrZijPt/9R+lmfK45ux65aksc9WimX4X3DvxEWemTv8J3CdY1Bo/KxTHMe3KexepVVWrcd2r7e
 /mQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_110359_994834_49965496 
X-CRM114-Status: GOOD (  12.08  )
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-30 14:51:38+00:00, Lee Jones wrote:
> On Sun, 29 Nov 2026, Heiko Stuebner wrote:
> 
> > Am Freitag, 27. November 2026, 20:25:29 Mitteleuropäische Normalzeit schrieb Lee Jones:
> > 
> > nothing against this patch, but it's interesting that sashiko did not
> > notice that rockchip_clk_register_cpuclk_multi_pll() has a similar
> > pattern?

Those and the other pre-existing issues can addressed with followups.
The rockchip changes are the only one that would normally go through a subtree.

Heiko do you prefer to handle these 2 changes yourself ? it might be best if you
have other changes for us in this cycle. Otherwise I can pick this up directly.

> 
> I have 59 clk fixes to work my way through.  Perhaps it's one of those?

Awesome. Could you please group those by SoC family for submission ?
It would help with such questions. Thanks

-- 
Jerome


