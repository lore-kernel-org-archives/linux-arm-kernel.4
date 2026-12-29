Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2D7606A69F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 04:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RitYFJy+;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Y1ZbXT+H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iVEWPL6eVtqwMzVjnp8WQRtbBrgDb32rtCrTVSUhWU8=; b=RitYFJy+T/hJek
	+V4mYk/OWQsuARPjcut408YrdyTzeuCBv+YmbLDrTGpefgV8Tc+/pC3IvLBkOPhz9BKQofzh8Rx17
	9SfsOx9voWgLItWNioTBc4s0SXPO33EyUbxe6O2IYeOucc23encwf/G9wRdWwZ8I1a0UI449rjHRc
	ciKHQMhpj/xKuku9jY+t8OWM7MjNSBPFx+Q2LWwKg/T1eolwZn6iFc3AkZPf6LoqJISROA6dDihS4
	69+mz/oYXT8T+IrXDpdV889YSFeI6ndtBj/6ChMKTDcEfu7V0OI0f4GENrXF7QO5VDZjZE2SFHLEl
	h/ih3zwmeCyX8ZAItNHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOVe-00000003ODi-1XtY;
	Tue, 29 Dec 2026 04:08:26 +0000
Received: from mail-pj1-x1062.google.com ([2607:f8b0:4864:20::1062])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOVb-00000003ODP-0hhx
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 04:08:24 +0000
Received: by mail-pj1-x1062.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so3780811a91.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 20:08:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517302; x=1799122102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iVEWPL6eVtqwMzVjnp8WQRtbBrgDb32rtCrTVSUhWU8=;
        b=zmcwD/m+12v74uIChdHa/ZlLBRa9pmn1EA7vxqmLNy9Uv0tVUpldfL90c26CoC3YiI
         vOC/4OPSq6uCmz3tEjkjh7SWDfaI5LoPIy2favdO4I6dCQekewySh4ZhrYG5BpYQFBlL
         /Pz2yt+iZs+LPtDaWFj9GfZnK+SEZFPef9qtX4U6h4nZnLEkDoNPhCtYcq+hwE0AsyfZ
         PpC8SJtCRr62a09G/zMVBdjZGQR5MoPwMNHZYkF8lr+GdZnUbYZyd80bdFXhIKrf/H+k
         O22tG4k7EVNvwR7xrESFetB22/xqjVnm3m7gWTP5vuQbvkIuyQoRAtxcqET8glNXuTZ7
         ETXQ==
X-Forwarded-Encrypted: i=1; AL+hErGmAhu/P7zT87ggGRgKTZ94DkJgdb9VtldYu2OlHn1dv33lL/C4aCb8XWg7icl8zLHmdio58OgUonnPsTRgXI32@lists.infradead.org
X-Gm-Message-State: AB4q+uGScdT5oRGOJDobnNQn0DiaKOaNBnwVIA5bDk/WpqH9nCo+/+GZ
	qY43/391R/RZljHEv5v55cH0YK4iQBZu+KNj6c03rCKmZI+aGReeJmCissSf5IhplrDrsuKdJYB
	UZ825VwNeXw6kx4id+qP1hhy3biNXBI/DR4t3VSZs2ScxwPaFo45fl4Y3xON95Y//5gXr2Gugsi
	uyLW0SzgOJiKiIZxlCXOVqCnVx7jJQBBqG4YGjm0PAVna21WJvrWu4oxj8fuS64FEXkRh4lXtOw
	UQjg/VyDoPfeSez92FHX2pbzy8xxC3Mse4=
X-Gm-Gg: AZFdTZeSfqlPlKI+CM2AsToAr31QkaYFugq+/b4CRfLzgddyr6wt3BxtrMdpNzKcdCa
	SQRCH0sdNiFWjQu2EJwEG5+xLQvcshiEjkG9U0YhDy5xKkZu4flTWy3bMa6dVWJBpeFDXUFHKcs
	zJej5AOCH3Jq1td9kh16lkxv4IcTfdgK5P4T9Bg3bLe0zEmpDHimsRsV23iTc8EKCbD0sr4aYFH
	DzPkIaa0qqhJOMx0bKHK8Hq4tpJtTdHkc7ImpHz6S1CWslZ4PE+Sf/R38u/swvWqvaXIU1BzCkB
	z8T1U6dDg6PbMpSZCw+KlKvhN421hD1T8wsnPp2JUgz5AgAv4RypFSNFJibrr40plEeNiR4O9te
	LbXVd9N5KSCmLgme2wemP0eKloz97lwUGKtrTEj9gQFFrjzeCWAGJSwRTxDjcRfBP0IB+WtJasZ
	9ez+ELQtIgea0VeYFxX32T0PGj/iNd1LAov6qx6CMx6CAJ0BsYVg4=
X-Received: by 2002:a17:90b:1a8b:b0:3b8:ba8a:f10b with SMTP id 98e67ed59e1d1-3bbbaf8de92mr17483452a91.1.1798517302318;
        Mon, 28 Dec 2026 20:08:22 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bc257c2021sm10752629a91.5.2026.12.28.20.08.21
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:08:22 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5608e3fc383so61314901cf.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 20:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517301; x=1799122101; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVEWPL6eVtqwMzVjnp8WQRtbBrgDb32rtCrTVSUhWU8=;
        b=Y1ZbXT+Hi5MnlXJ1Ns1rgRgCbiunueo6HI8EWmwKs9le0hBbW8zXwAnNOVfRnnoAwV
         HtuCeG2uqwOxfRpIbvbFWYlBNZ27UterkoqCy33O4gXAb5UKvlT5aX0A6dDVF530cjDW
         oJqKH56862ykJ/bA+S/Dq2EWcGbl31UaKw2dU=
X-Forwarded-Encrypted: i=1; AL+hErHCc1qrlqoJSS+xO/XZwsF81XbbZHkRoUxZjekgRSfBOJVhZglBVXzMdtOhaqXtUg+8X5sv3EAih9URFfSopnm0@lists.infradead.org
X-Received: by 2002:a05:622a:4cd:b0:560:81ea:ba0f with SMTP id d75a77b69052e-5608f45e4a5mr407161011cf.14.1798517301262;
        Mon, 28 Dec 2026 20:08:21 -0800 (PST)
X-Received: by 2002:a05:622a:4cd:b0:560:81ea:ba0f with SMTP id d75a77b69052e-5608f45e4a5mr407160741cf.14.1798517300877;
        Mon, 28 Dec 2026 20:08:20 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef40935sm245984966d6.40.2026.12.28.20.08.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:08:20 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: arm64: bcmbca: Add TP-Link Archer AX11000 v1 based on BCM4908
Date: Mon, 28 Dec 2026 20:08:18 -0800
Message-ID: <20261229040818.3480993-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218154217.559880-2-kudzo51@gmail.com>
References: <20261218154217.559880-1-kudzo51@gmail.com> <20261218154217.559880-2-kudzo51@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_200823_209476_35AB712B 
X-CRM114-Status: UNSURE (   9.30  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 18 Dec 2026 16:42:16 +0100, Kordian Chmielewski <kudzo51@gmail.com> wrote:
> Add the TP-Link Archer AX11000 v1, a router based on the BCM4908.
> 
> Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree-arm64/next, thanks!
--
Florian

