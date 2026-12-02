Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAD1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 05:02:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e9H466HE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=K6sH1B7x;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=iOl8rRdh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4kBGwKHhdAjKIRWOhqneqRyPm0kARfC4QvnNyIyi5wU=; b=e9H466HENnDM2N
	p0w3vR0ItuoHWg4fqpH4envybYyAhQrm2AmPSjRKbDjxg6M4YCp0aRls+4pBktYaMs6qIXgIVTwOU
	lzXhaxqRmKjj2Yi1BW08KtkaE3+IlmPwKDjkN+A/lgBXh7OlFgLKGDJgsfBECnbN6lybzfQAX8Z9M
	giIwgGfETb3SRQKgiV0IjdMarejSe64Ry1RybpXWWLxgfJHDoB0FsS+oXktCNU7IpUJ3Tl8S1z/nx
	2Ntg3dH0pJ2VweeHqUeLS5y/wpmJyv91I+oiQevE1m8Kv/J3b8mHUzss0RKBPE7HOjoWZQsvOmpZN
	eVh+z/GX8TqxEgqBXTUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcTa-0000000AFaG-25g0;
	Wed, 02 Dec 2026 05:01:54 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcTV-0000000AFTJ-28zB
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 05:01:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=4kBGwKHhdAjKIRWOhqneqRyPm0kARfC4QvnNyIyi5wU=; b=K6sH1B7xe/puTO1vlzLmR7euJM
	i6RviM/A1GRjILzbuSrREzdXJvzOqlyb63DQNG0gelhJsOY4O0pOBZvHZN5rAOfjLb13LF+Ejad9w
	TKnSwdAOMV4LcuNWl+iJ7cWP8b6YTGLZ0rTGoSeACBApCB4GB9XAd6+qU3dBZ6fLN7PBk5FMEK/lS
	ng6KGb0OVD1xljmCu5+zOUgLnf4+g4kW/2gyCmhCYfK9PDXwSGocmZK871CAv2xYxqPcPeUyVCoY9
	X0ujSkd0gAzFVW1Vn7svmKminX18ChS8Qc0/XGc6cF98p9aOoaP5DCw9r46eWXMken3PrjW8oFMkY
	B+faLMbQ==;
Received: from mail-pj1-x1062.google.com ([2607:f8b0:4864:20::1062])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYcTK-0000000BoTi-2rM1
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 05:01:42 +0000
Received: by mail-pj1-x1062.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso5484203a91.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796187696; x=1796792496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4kBGwKHhdAjKIRWOhqneqRyPm0kARfC4QvnNyIyi5wU=;
        b=RNq3n5QaMqWvqwiyzaefUfATPr65KdXtlSzrB0MBXuux5yGrqo8LvO6ya7aObIvAyW
         X7vO0f0QQMZJsypDdSVqEoo1gEpVktft6zKo+ciGXY3eA46dSPKje6gSRFuXAbm+pfo4
         pGXVq4UA9N9WEQd6wrvj/PD0fF1xZb611k108Cdhb8epxWO/Rc1Fqj92KU2HkkiPUlE9
         ymUeTuLOq0/xjsOem+ahvt2U6cywYG5wf5bpKhSyBpCdB+tt5EZQHn/9dOAzo1o6BDs6
         HSVVFTSwKcEs6BuOUJS15HIaAavKzCqEdTHlkR97sSpTePYi4w8vYs7gqrLg+j44GS4t
         olEg==
X-Forwarded-Encrypted: i=1; AL+hErHXPh9wBusDsDS2h3W3C9Ud3RsfO8c/5UqZqT2C3M7ydIH5n6lkEd6Q+babd2maw0HSzWD6fpLIi4r8U69pxcAW@lists.infradead.org
X-Gm-Message-State: APuU4Z+zHDSt1HrS5812C6l94nx+FToz/UjLuEqeCk9tUo3XjeD0WPEw
	qHNbOLqgxI4DxwJ/vtH2xZU9McaUiHh/fLKSeNecncE1ba2kOPUQqcZKg8O6f/T02O5HEdUEhDw
	Ob6otWKhAZIGk/4URoOdJ5TY0ChnKWJDkQdeCm/leMPmIj0bHSqXFABwiEuKLDUU+uAQmxNgwxy
	C6x6DgsREbpEx2ohcefYrQw4GtqnrTnpXibv25DkxVLZEoddRXY5yvyfCigFZnTd7zC9rKJKh3j
	0O0m8vlfIgJCH+3ry8zw1/8s0utxvFGqPE=
X-Gm-Gg: AZFdTZdZ6jN+5EKbfB5CLYpCQzONCNvIgJoGCVHkDqHfvOwxjLD/B4RC09XwpE/Oxo0
	GcRtykPQZjF3WMBUStgDf3ojYnZGxSySyldYLZRhxFKqhrcAFN9PFFh6HiGvfVpQ+U59CFZL7ob
	Rn2K10sRmCEHY0W7G+enAFjmlzhvV0uRQpFzGBAHP0jqB7FxanhZguenp36mzovNEHfovQRRrsp
	GFm+M7QfEMy9edGN89hT3PeNuA87D0JAKPQ9Lx5WZ5S5G/Pzk+rri8PSVUb2u1OPjccLcyKJt1m
	cOKs/rbvJMmhVNoocqeuHKsciqCd582VHRI9JjECp4kk/6fX9bJw9Z3GENheJX0kes8SBua8ZCl
	tS+i0NczpIItoNbzAdZrXw5oxyqAzH+P6qPFUd+8mG1D+AKzP96ZXVgoifsG+yQJJdyNvuJElIs
	qIGq64MQOHZt3S8452m+4wCmDDvUMYXpKb1RThN9eg/1E=
X-Received: by 2002:a17:90b:134e:b0:3b3:c2bf:de33 with SMTP id 98e67ed59e1d1-3b41c93a017mr38741146a91.40.1796187696229;
        Tue, 01 Dec 2026 21:01:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b535eb5f06sm4798879a91.1.2026.12.01.21.01.35
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 21:01:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-946038e22f5so1371178685a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 21:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796187695; x=1796792495; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4kBGwKHhdAjKIRWOhqneqRyPm0kARfC4QvnNyIyi5wU=;
        b=iOl8rRdhcctKqAmPdBi94HQq7q4hYtBytWGW+airm5VyOBm+Zo7Rz0ivMZ81LbXDz8
         3ULhw6di/LOVQF92bf7l9onM0WfFsaYU4V214mVbAXWSPkB86hc2UM5pkL38X6iqdIFO
         XSx+N9QlHfwB9v2QHzBOXA+0klGEGXVkxQbJo=
X-Forwarded-Encrypted: i=1; AL+hErEi0UPbng8Ey7Mm6WzHVS4UkKR5fporPRyL4XRiiVAn/OOFrzT9gP8AOuax6DSV70X50VFAmQKbu0Nk5r4l/GRa@lists.infradead.org
X-Received: by 2002:a05:620a:6f0a:b0:93e:c12c:f147 with SMTP id af79cd13be357-949bac9c171mr6556893385a.81.1796187694982;
        Tue, 01 Dec 2026 21:01:34 -0800 (PST)
X-Received: by 2002:a05:620a:6f0a:b0:93e:c12c:f147 with SMTP id af79cd13be357-949bac9c171mr6556890585a.81.1796187694537;
        Tue, 01 Dec 2026 21:01:34 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3f2de5sm2976996485a.29.2026.12.01.21.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 21:01:34 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Hauke Mehrtens <hauke@hauke-m.de>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	=?iso-8859-2?q?Rafa=B3_Mi=B3ecki?= <rafal@milecki.pl>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 20/22] ARM: dts: BCM5301X: DIR-885L: use gmac2
Date: Tue,  1 Dec 2026 21:01:31 -0800
Message-ID: <20261202050131.4064087-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261121002603.25254-21-rosenp@gmail.com>
References: <20261121002603.25254-1-rosenp@gmail.com> <20261121002603.25254-21-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_050139_217231_ECA7DB3E 
X-CRM114-Status: GOOD (  11.51  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 20 Nov 2026 16:26:00 -0800, Rosen Penev <rosenp@gmail.com> wrote:
> Commit 473baeab9294 ("ARM: dts: BCM5301X: Explicitly disable unused
> switch CPU ports") left port 8 as the only CPU port, and port 8 connects
> to gmac2. The MAC address from nvram is still assigned to gmac0, which no
> enabled CPU port uses. It is also the et2macaddr cell, which belongs to
> gmac2 by name.
> 
> Assign it to gmac2 instead.
> 
> Fixes: 473baeab9294 ("ARM: dts: BCM5301X: Explicitly disable unused switch CPU ports")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>
> ---

Applied to https://github.com/Broadcom/stblinux/commits/devicetree/next, thanks!
--
Florian

