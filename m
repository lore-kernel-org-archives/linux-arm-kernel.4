Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0619C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 06:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r5rfshZB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KiOOAyktNYDgVVr025zu4IFVvescLN3S9PmR8Y7UcEw=; b=r5rfshZBJs3uJ2
	wqPJd9CtxSnHw5LySlsInenacKjFdTlRvtCmnlq3g4e7WpDIDnsR/kqUeJJJ+/SWj0sFiFv+fzp4c
	wEYC6Q0ELg8E5lOW4P8HSHVus6VWEGa40dh04R04bkKKx6BIqi6c5GdxrJjJMxfagZU68Dh4QzXkS
	8Xsft6SD6ZfdPAmHFzbDAHE9OB3hnhUfCcTIpllL/nFBfXA1Hgd9uo8liekz37LRSV0l/j2woBaz0
	sNcrdVrEhlF7YEGrpodPxKpFOHtAV67P+9O+GOGvbCX1WeoNir7LjIUZKGDIF8VFdDrmXyABFoy7W
	QjWVIrp/7zc2gEfaslsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhL1z-0000000H4IE-19dJ;
	Sat, 26 Dec 2026 06:13:27 +0000
Received: from mail-yw1-f175.google.com ([209.85.128.175])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhL1v-0000000H4HN-3Tpg
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 06:13:25 +0000
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b7ccbd5fb2so33963317b3.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 25 Dec 2026 22:13:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265602; x=1798870402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KiOOAyktNYDgVVr025zu4IFVvescLN3S9PmR8Y7UcEw=;
        b=MYnYnHgdEs/3A2tTJfu6o6jh29qJXE+zBRG1ZKa3KB/fZSAmVOHyvgoVTTS+Morrzy
         5C0rt+r11UtTXNJmyB4YHgeKxeFcno5CFrGZAJzl35lLHlq/95lGzcDYtlAghPdYou0U
         kFAsgHE6wAW7MtKw3XOeZ5/xcWWRbNxONZQQLfFiUTM+TEIT8YlcSEtriCvi15uJ/qWA
         b6dr0P6cMLvQGj9IBt3eFyRIr3K6UMvtXW6J58DpRVrORkmxpAIr9D4/ku+R82gBFzN8
         pZUteWVyAMOiWUjMY2lpAucnJg4usSFal2792804x1o2uekgiYKQWOMJp+AzfAeoLbJB
         zUOg==
X-Forwarded-Encrypted: i=1; AL+hErEqxToZ075AGqO4Xrg8CLLFDMAhH0fx1mg8qrkfImYDpci8j3X/7LHyfDBtlV+8KfmQY5fsigPQweMY2G4HCcOP@lists.infradead.org
X-Gm-Message-State: AB4q+uGWEE2mx9OBSMcHYsAjWjRQKnGNl0Ra87DigFkCWT8ZoiMYD6lM
	wieYuLHyRRYHJkuCq5cYBdObriAYKWjK4MDVBSLmiak8TkF6RWmOv0OQ
X-Gm-Gg: AZFdTZflea7Kf+vxL/X/7XSzY3xrQZ7x/mNVf3Sp5HQDfKgYW8S5iqaxtyjEDNhk+jY
	3dXqG5+Zc2wq6z6G+dzZFNDJ5WvmL3L8Ju8bH2VuauXlgTQ0+KC2qWeo4S/XbZ+8qkjxbcwVRuM
	tdu4pYZPqFV1m3bsxpMJ1o8HGyR+zmGrFr7MUWCsWPMhNnky7jw4tMfKmnburtSQzkw/b5SoGpq
	sH8xqvOXfi3Ok/YwwwvDDLrv6GpVAzcfPrdjuWj49yNwvS/U2J+8242AT6Huj3J3SC2AAc+j0TP
	bCv7Z293Im8uhbzx44FygyzogC1Q9YKR4Fmw3teve4svaFLJ6BbaPNT4mwyGTFIzwsqDzeTvaDc
	E0pCSHwN7hLfFsXcUdpIwRc1Xs3R0wy+olHgOLhEqOllkyCL5MAIc7BCARqyMR/xqejCB6H5vOs
	4qVInWR/OSqAhXrbEqlhH56vYglr14NdAncBznVSVDXJkKfke5NUfwr2BBDBGbMRKssiAD1WTue
	WDxmJyekIZFJIYD0Vl+teCIxFgs11uJ0LF/fUpWRiRaS1gUlLE6CC8jrTfiBgCNechYOJMWo0s6
	ay3axuVX2YFfztaTWPz+C3y7LyHvLJiBhYY0pYzEX7Lndu1k76BHFL+IXgsV8nYg+MJm6u3BFDS
	HvdiIktaY91DxcDc//0kgkmFFM0dOFUxuRzVEjTp7Gq4CxMlHwiWk
X-Received: by 2002:a05:690c:e213:20b0:8b3:90df:3952 with SMTP id 00721157ae682-8b91925e1acmr26661017b3.30.1798265602238;
        Fri, 25 Dec 2026 22:13:22 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8fb6befadsm82221827b3.27.2026.12.25.22.13.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 22:13:21 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Alexey Charkov <alchark@flipper.net>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	=?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ryan Leung <untilscour@protonmail.com>,
	Ricardo Pardini <ricardo@pardini.net>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 2/5] dt-bindings: net: ethernet-controller: Allow a unique ID NVMEM cell
Date: Sat, 26 Dec 2026 01:13:19 -0500
Message-ID: <20261226061319.76832-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261125-rk3576-otp-cpuid-mac-v5-2-b3125c9a5fc8@flipper.net>
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net> <20261125-rk3576-otp-cpuid-mac-v5-2-b3125c9a5fc8@flipper.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_221323_995208_4C94BF43 
X-CRM114-Status: UNSURE (   7.40  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.6 (-)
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexey,

Heads up: Jakub applied my patch that moves nvmem-cells and
nvmem-cell-names out of ethernet-controller.yaml and into the bindings
that use them to net [1]. It conflicts with this patch. In your respin,
"unique-id" would probably go into rockchip-dwmac.yaml instead, which
now allows only "mac-address".

[1] https://git.kernel.org/netdev/net/c/ac2d0345734b

