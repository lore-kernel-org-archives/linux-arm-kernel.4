Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C54A606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 13:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YHlP+cWi;
	dkim=pass (2048-bit key) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QC/GbsMw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=; b=YHlP+cWi3A2Hrx
	TxhdicCVAemHERzTvgunVut+YjVEvHn9ZyievM0SmIizqOKaRbYk8mxqUKtCCQ7D8ywQFP/kboSGe
	dLBCo8ZQ7eFdJRlxOjGuWyJpJTRTRChI2WlhH0gEpDFJHEhJmskbxhiOSdY8wAGYvqn1tx3HrGDkx
	5e3IxkPd2DRp7KlyVfTHmynieExrLKkTTCA4WxlzDttfRBe1fDm33fZ4J+BEWENPe7G3M6zY+xPlh
	Zw4M54pONN9AlXSbqLRHsRbwqpG5t86TMpNj5YWHTXAjUA+vB4PuZ6dPcfdhNRbcGBb7iYTo/wOH8
	rx52sNxFY0Tte7qqZd1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavdp-000000099NF-1I0m;
	Tue, 08 Dec 2026 13:54:01 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavdS-000000099AR-0J8d
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 13:53:55 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so39929155e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 05:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796738014; x=1797342814; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=QC/GbsMwSeOjaCCDEKWo4bcqr/bu2PIg2gyL9rfpgb92LWz3Dc6u80k4CRQUSxS8bV
         hEHLhYh6C/5GpPlYdHchy3+5+UbC6RW2WJGxCNjfpTpiVuXviq8IGpNiq/W2xG68mAJ6
         vWN5wIq8hOC+6pZKJI+bbtePAozSZzfXDv9t113/LHYpd/01FsFe9n+1OhcgUPh1tRxl
         8EEhvdczIHWuCL58uP/rqbKmGZiMI3wa+DOC4rNclsZaOvmDZuh04haEUr3JiVoLJhpa
         yBxftG3FAjMxZDWfc/MuDECcjo5UZmsgQsSfv1T8Ffi1En5Aoe51VvM2oVdAzMPZkqeB
         gnrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738014; x=1797342814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IX9gP+J/Qgq/b5/dfGki5zRPkEejnVECK8v48yYCkKk=;
        b=E7LQ0VEaiH4H95jB5Q+OUyN3u/mPYg6f6R4kV8gS3qXnAcztjm96ehmTQlkQcKjLFD
         /01TQHJFbDKnDeVj9Op9TnLF+eMnzBo62aubtrvPJSx3CE0ZilUxfvlqZS8DPkDLu/zU
         VFqJagw9ST2t+qjkq/dHyIazX3U1rbxXa6WZDwDaVCWEIUjFBtXIZh3gzs8zBtA++rH6
         O+9Kgv47dDqsNwGeHVtBadV05MoCD2RAS6LvYiwhJd/CLZcBOLXI+Hm/qSN5nmuUhToQ
         RU6kDA2rDsV2PxSh8GU10oQ6pFSwdYsuYrwlO6PrOn5bnxNV4QN41rCkvF19broOJEsv
         YRMg==
X-Gm-Message-State: APuU4Z93h76+2yvz4t9bUHjE6s1DZ2R0WSEDQq2XIPsECrWwLZfAGQBT
	Kxk8FmJfHOSBHmAFTIJOzyeat7S9vslwhP/Cj1gJMrIrAONJNvsRPhUpsZ4PePr4pm0=
X-Gm-Gg: AZFdTZfdZ1H57Jt0Nx0K6z/NqKMeTn+ZPXVaGQuUaPUAMmbKendBnMhF7yPKk0aq83x
	AlXuyTHdQOhSj1PUye5GoJAx2lqN/cMknY8i/+iyfR7jZ4bz7zOAthjOoPhJprnw2p2/Uyx8bQX
	pP5PLa2kBm6lwLIHYEDTWE+5N1TCQuJJ9qtEaK/VtMDM8z2g2p0NOriJzJGnZw8wezDGvXnuuYz
	bF+bu7VWtG9VGjpKy8E5g1KO7506YbliyfGiNKosEVxFE6UnVWKbv9YFGIxxnts2fVn3Dyy/FMt
	9YTM+/uqHUilptWjIXG3GrrwoeKy5IUrKbFEwWQYQl3XQXETrTAqd+0QbE9UdKeU13ZQR8WpL+O
	2BrQKZrLPT+tWGQfMd3TcDSHWSDDrCGMkCuz1J8G7KoAz8i0gYGDkTaZul3uOsLCFKTjNsyHCwK
	0fqbor5+5IVYj7r+wbh+JxkEN/wRj/WiPUiqjk7Op1oymYGJBmdwGTqqqPVSqQkCXmxkLIPzY3w
	i5GYba5+5Or8i8KFgb6PCqRGhKRnftldMllcGnmxJM/AGx5Bd+hnjh0ZyfEhRKk9vvw6l7qZtgx
	Sy5eOOXPobY1lkq5ALHEIbG5xGxhociM7A0xjMEVddFQmI9DKYUzLqiBe6Z/HXamnk7ojUw2EV6
	PMzs33KrOYQ==
X-Received: by 2002:a05:600c:4505:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bbeb8d54b0mr298537365e9.32.1796738014027;
        Tue, 08 Dec 2026 05:53:34 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3b1easm82158535e9.10.2026.12.08.05.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:53:33 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Vignesh Raghavendra <vigneshr@ti.com>,
	Nishanth Menon <nm@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Forsch <alexander.forsch@bytesatwork.ch>,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH v3 1/2] dt-bindings: arm: ti: Add byteENGINE K3-am625
Date: Tue,  8 Dec 2026 14:53:06 +0100
Message-ID: <20261208135307.595603-2-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208135307.595603-1-frank.obergfell@bytesatwork.ch>
References: <20261208135307.595603-1-frank.obergfell@bytesatwork.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_055338_176988_BC480BC7 
X-CRM114-Status: UNSURE (   9.21  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the vendor prefix for bytesatwork AG and add the compatible
strings for the byteENGINE-am625 System on Module (SoM) on the
byteDEVKIT-am625 carrier board.

Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
 Documentation/devicetree/bindings/arm/ti/k3.yaml       | 7 +++++++
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 2 files changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/ti/k3.yaml b/Documentation/devicetree/bindings/arm/ti/k3.yaml
index 9a0d62234058..1ad83660225e 100644
--- a/Documentation/devicetree/bindings/arm/ti/k3.yaml
+++ b/Documentation/devicetree/bindings/arm/ti/k3.yaml
@@ -50,6 +50,13 @@ properties:
               - ti,am62p5-sk
           - const: ti,am62p5
 
+      - description: K3 boards with bytesatwork byteENGINE and byteDEVKIT
+        items:
+          - enum:
+              - bytesatwork,bytedevkit-am625
+          - const: bytesatwork,byteengine-am625
+          - const: ti,am625
+
       - description: K3 AM625 SoC PHYTEC phyBOARD-Lyra
         items:
           - const: phytec,am625-phyboard-lyra-rdk
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..b88083c1b0ad 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -285,6 +285,8 @@ patternProperties:
     description: B&R Industrial Automation GmbH
   "^bytedance,.*":
     description: ByteDance Ltd.
+  "^bytesatwork,.*":
+    description: bytesatwork AG
   "^calamp,.*":
     description: CalAmp Corp.
   "^calao,.*":
-- 
2.47.3


