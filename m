Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E056606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0rVXzmrx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erGeCjpJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yDAhre9PploLl13u75L9lAIJpMeXDhqkQYWkgzVEUto=; b=0rVXzmrxTfWnF9
	RSyLchfNW6nH3rcachhaYgfOd46sH9aTqw5GwiFihFqDZm3ssoYEWgcJ+C/PtugjikQzndH+YIBu9
	FPFXQUs9YeQO9RDa7njMjtThiN/fTzI7W9shsaWVlOCzSBuo0nCEabSU9gFBwMqHgflis0ETrvAqk
	FfI/z5tzpMPUg915fkhgP3UVglpkPcppkXg3ia3p6/uuA7pEve9I0vePbh+qRVY6CL3mt4pfYfGmh
	zbRckCBztjQOxxRVm5XuwGmCx8I+7+4dv/meNhhD03vrD2rGvZfzUah+03JAh3PHdsbbJKYEdsE/n
	tJr3RMkdqQ1T/TE0IIug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0pe-00000000p5M-1wqD;
	Fri, 11 Dec 2026 13:38:42 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0pb-00000000p3s-279D
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:38:41 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so682280a91.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:38:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996318; x=1797601118; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDAhre9PploLl13u75L9lAIJpMeXDhqkQYWkgzVEUto=;
        b=erGeCjpJLXZ3smIFVjsjpNjfjOEh6zWnPm0DEOU97vpE+UMS0TUNzSYGJEh23Jvrsq
         41DRUJRaeL6AUmgKn7ob2oFfgfCFHHT8pIuKX9BFw/PSsB9D3iwf7Mf2WvEVEC6HLNyz
         WzPp+zEXgK60exckxqaTxnX07uB+8rlJLQZ3UgpLDzpQaIB3TrLU1DowYiF0Z12srFM7
         uV4nBT1B0ofzDsLeBadABVRH7dfS0bF8CZweGKQoVxwSOa6AbdOut0hshDtcE1f6e9p/
         17omNaeLHekykz0+Hr8fWlFl4oVa/XtnoykFUJD1ZVxe8dGTBeMOen9sXMfbOk0kItu6
         Snyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996318; x=1797601118;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDAhre9PploLl13u75L9lAIJpMeXDhqkQYWkgzVEUto=;
        b=vmWEwrfChVrosCNAMcGuGWwg4244hV9zG60Oh02YgsMyVYxGnxDtt1k2SRItECHhh8
         bej3CedYkX5w7+Mi9V60Fo8zOmwRqTYFqa6GWW7Y6R3bXzNaw5pkH34WP5Sld2unMGJN
         BK7QKuKPsZgXenJB/m94I7lYNBIL6f0LtpbijYsYn82/acOcVcCyjUXY4SFBHGIOk2/+
         oOlr4ykcvNw61WR1btkPv0mRAx4JrQsFYDKxnSYnT7cJHGPKocnATGxPOwCHCIqjQRk+
         ejEZXZ0uuAhmBPUX2lBuxNYjSdIP9gjD0rJNmdvRnpK0LD8/lpJH761r+rgQOceAajmf
         FSqQ==
X-Forwarded-Encrypted: i=1; AL+hErGaL2Dgq8BP5WUFTu8E7QX6lrkv7MD5+SrGb+ddJufSxsDmVHgLgHGhuAT3nA543JrPRUS++Wv+H9UVCOiG/blM@lists.infradead.org
X-Gm-Message-State: AB4q+uEDxKgiv7CyeZPrvMmZubY9mYcOAmx3ALZ0qfwU60kjgXMjmgz+
	PPowNTYQ9P1yWI6/tlLWJ7hlLpCDQu8jRcyBTZkkycAAenz4FwfR5K7o
X-Gm-Gg: AZFdTZe/cRxXYwRSoA6Jhf6MD8KhdItrf5y3Y6cleYL8zuXxSEYajTDYrsU/Z/Rjotq
	hKRI9LbmtjW5jZ04CW1YgvqzdtoFcnd1ExXa2adg4pethqBovqSFKdZlLgcFicEg4ts2x63YF7O
	wVRWEGJ9dOXn9xggelYpqoJLuu+5+qySZZz/gSAZZ3yVmXkfHYtJnK4TPSoW0N0qpWmIsJ36mK3
	SikrAyWa2AMsZnE81S3RO5RKxkKsMSCVF/QA37vQ9skEDefIkaD9+T/TzmNKNUHpjIRvnJu+ph2
	xGr/dmvD4pCluspefSxudPLI9Rl5+/gMUonpVlPAT7JiQHOIgACVzgnjedxJndxpR5XK7YvTUn3
	Xe7p0pfwmVv1GMbU2iIrZ4i3AIKCDfvJe1CthiGXrP5Y2BKBvw8B2jmmY2uuMuIsCxfJk+0WU+y
	brhNaBFwt4i7/EL60pXJYxB/W0BGepPbzkuHvSl7B5Zz0IF+AFpmYjakUjO8CNAFYJq6AvuyR/k
	rcklfYq4OZsrRe2j4dZ+V/fh9PIOl9zEv/HRAyrqesmTHXDDfRNb1w14GL/yZ2mwRE2MdB2IxtG
	7Zm3G1d2Cq/zPt0pBNei2JkOYOYjL4brWE6bypUY5xYQkSyWc1zwcFKR3CMtZK+b+NtMxC2OuYS
	ExH0R5g1yIlfzzYFld+isT8LK0q3O
X-Received: by 2002:a17:90b:270e:b0:3b4:fd89:5f54 with SMTP id 98e67ed59e1d1-3b8ba811a64mr2301947a91.44.1796996318584;
        Fri, 11 Dec 2026 05:38:38 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1684170a12.27.2026.12.11.05.38.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:38:38 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v2 1/3] dt-bindings: arm: mediatek: Add Google Tarkin
Date: Fri, 11 Dec 2026 19:07:41 +0530
Message-ID: <20261211133756.18950-2-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261211133756.18950-1-sinha.aryan03@gmail.com>
References: <20261211133756.18950-1-sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_053839_557929_24D38246 
X-CRM114-Status: UNSURE (   9.94  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Asus Tarkin is chromebook based on google skywalker platform (mt8189), model no. CM1405/1406

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 5a4779d9b..700dc4293 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -390,6 +390,10 @@ properties:
           - enum:
               - mediatek,mt8188-evb
           - const: mediatek,mt8188
+      - description: Google Tarkin (ASUS Chromebook CM1405, CM1406)
+        items:
+          - const: google,tarkin
+          - const: mediatek,mt8189
       - description: Google Hayato
         items:
           - const: google,hayato-rev1
-- 
2.46.0


