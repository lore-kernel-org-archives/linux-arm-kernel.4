Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D056606A331
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 12:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FRQUvyVG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOyTzVRv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CZ8u+0/+uTI5oAx+EzQX35T8aGTbH8WoV0umkGkvZuw=; b=FRQUvyVGflNWBL
	zSamQAUmhL9V4sDVcSS2DbB9s+PxQEHP2ck5++n46d+IYW9T5EUELuKzm3/doQbNEvMdPJHeZh/E0
	+dNa2N0FwXzQr2sozJmGILdtrrc1JA7cO1bbZhHD13h5XwrpEf6YoaURt3xt4ozXMH8MrUueBA5GD
	+HmHrzTGwKtzNjR9cnJIaC/D5et1u2MqjsTIvZbyGKeOt+QLKKjlZxbKFo7J1w2NM4pNexX+kgaCy
	DUwkpXaemRJntFuhCzAmgOu5xdc5xwCDmTAJr2/CcRmZkPyLySaBmpUszpfOSREa2M5v2D8EraNVa
	ehncTFvSW6UAC1fnEH6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Eo-00000007UST-3ohN;
	Mon, 14 Dec 2026 12:33:06 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5EW-00000007UDk-3DlK
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 12:32:50 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-3282db206d3so7537374eec.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 04:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251568; x=1797856368; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZ8u+0/+uTI5oAx+EzQX35T8aGTbH8WoV0umkGkvZuw=;
        b=XOyTzVRvYOwQB3TEMRwiO2f7OmPu3qdzfR3/qoZo+3ey016r4Jc9/nreyKWy/nse/E
         cZdMxRQcjBJzwe+ybLiUe1b6zMt7k79zneQFGQZoY7fTl7g9yAHN0k7WrJpsTTGcqIdp
         dX9wozrlDozjnm8v4JkTMIlt+bxZLfCdoHt60ygZ9K9Q/pQj44aBgF1aqTQCOpF7PjAV
         6SSowl6pBgSkTc0A9I3J27t56O4ye4Rg0IG/VLDNGumVXQGCyaJPEYpqtBowI7qpvwu7
         W/kMg7UEiHbXj90RNRn6tCW0spO2sRfJkhFOWxMkG8UheMNLt7sU118tizt9pISWNlyh
         OGeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251568; x=1797856368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZ8u+0/+uTI5oAx+EzQX35T8aGTbH8WoV0umkGkvZuw=;
        b=qTIwjkj6MH0tT2i1+5aybkphAwgSWo2EDNtXxjbDlM9aZIzt34oDnQTCk/C1gUgTmn
         Z8QivgnClOoGgCgTe3PVLNiSSR23n/phK/jYowx+Kxy5rRysAO06aAsahLvlSP/EP4ma
         oRpXwWc5X70v22RtlzbVJxcim8dvk6w1j53KCop2qgedENybphdPgykUCEO9OqwFUjvv
         akyK7joBVfAc6FMCYl4N/ZdIa4jqJtA945kDdfa9PN5cPzOcbEED7VVSeFd53A0KWx1M
         gVqgKsEUxapy9RkxpAR5l3kCWJCX5G0HON+QqK5uAMjbuvJDtOQDQircGISB2pbyEO9J
         eoBA==
X-Forwarded-Encrypted: i=1; AL+hErETv7PNlCDbZxnZTYS9y3YvDBG3Fa9xvFrUBlRDkM8GSw7QWqnv8T6EevtAyJbqAJg6uWh7BS8IS5lkuQ/H4ZVi@lists.infradead.org
X-Gm-Message-State: AB4q+uFq7tXXak4hx/RISovpHCXs6iB32zpIFBpGGUHBsn8FHloNusL1
	i0Jqwbq64dCM35ao3SXwCzCPolr9AE6dF46m890lWyyrFD7eLH7WpiIT
X-Gm-Gg: AZFdTZfkSnuSVfedF+4UE3aph9Yh5p7JZOf26g98tuVF5DxYfSDuKbjwl9RK8rFYaTF
	EvU6pZ1GhiDTrlIaO8G8qffV1CaiBbrvgS9lgZMfjLWsLj6Wo0HgFt3x3ZjW8xtDM3vMQ/O9EK5
	TDfR5T4xwrC3hLDq2AAYjYYDn7a9gZlPu8sFjqaRrkzx+iIaJcMFusNHWX71rCG/azbiDLF68GR
	w8l4khReOn8oVydups2ajUM3Ft6YZP5ujISnOQIyX4J7+H0MKJBIUjZ2gyj4B4EsxxkPHLLXRdH
	6oJNcoMxuow0f55O9AsAKs9mdtr8as3XRGsNZ6UAHJMUG0Cr241tNZJb2775TTCl1Wxuih12PO/
	0o+mhzuStZGwnfrDHlo23umMcvpDx2/J0hH31//tEiE4nGz4//caiF1gxKFKVlJ1EkTrCvlTIla
	jwSltDGJMnzwJb3hKyDlNaX0lgcsbwiP+W57SD2M4rvOu2xENmDQ3wLGFQjJSvNUwV+gFu5uykj
	eoHZlD8CJVyVAs4juNAVvfFVSj9ZurJf0z0MYYAfOOIHoRN7ufq9iDG2ZUsW2Sr0k4OHPGVmcpJ
	UDRcUhPi7OIF7oFm2MHURNavvMFrEbY2doE0Mu5+x5GIUCcyyVyeUVW+SgS2DuUQsyrlYv/UXpY
	=
X-Received: by 2002:a05:7300:8184:b0:387:3d9a:d2d4 with SMTP id 5a478bee46e88-389fc93d683mr7765596eec.19.1797251567680;
        Mon, 14 Dec 2026 04:32:47 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:32:47 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Nicolas Dufresne <nicolas@ndufresne.ca>,
	Jonas Karlman <jonas@kwiboo.se>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	=?utf-8?q?H=C3=BCseyin_BIYIK?= <boogiepop@gmx.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 07/11] arm64: dts: rockchip: rk3588: add an OPP table for the NPU
Date: Mon, 14 Dec 2026 12:32:29 +0000
Message-ID: <20261214123230.1896182-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-8-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com> <20260922080114.44662-8-royalnet026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_043248_846088_EADA847F 
X-CRM114-Status: UNSURE (   7.75  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

On an RK3588 laptop with mainline TF-A v2.16.0: pinned at 200, 400,
600 and 800 MHz and through simple_ondemand (which also visited 700),
the rail at 700 mV for 200-600 MHz and 750 mV at 800. The 900 MHz and
1 GHz entries were deleted in my board's DT for the test and not run.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, 200-800 MHz

Thanks,
Weihong

