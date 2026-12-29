Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC6C606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 19:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T/hVzMI2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6Qpg03W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=k3bOsYPdKci1t+n0bsmD0I/H7T2UOPmmouHd7Kfq3m0=; b=T/hVzMI2uueQOReSv3oK7ZQR2S
	J5hwgy6hWSKmKPQu7dd5yOMr3P+9arUxNql08/crXxq/HVWwByjQ6kPWdjMfqVWjZ4ZyrzKczYEry
	f2ZOLu13pjvJJnbiwvaeQ5n207XYkcDMWTQpZpBt09/XF1x+i8wYJx1XmqIkcdI9vNMRLmh1K0nDe
	sEUUkzt1Sa22Q+NPHTfHFS+6sQ7qG3H+FGKn4fhZeLUoDSCtOMUnIt4kb8RXkycEkfBNPn4Yei4vh
	2pR+LUn+CnJ409BfDmToz+ummAx2xKVcsn5oOQWkE44N6x7sLXCEZP6LhE2v0finpmjNRzFTkWHUQ
	lK1P4Vpw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xid68-00000004Uid-0CzY;
	Tue, 29 Dec 2026 19:43:04 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xid64-00000004Uhy-2ivW
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 19:43:01 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso54323375e9.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 11:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573378; x=1799178178; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k3bOsYPdKci1t+n0bsmD0I/H7T2UOPmmouHd7Kfq3m0=;
        b=H6Qpg03WQlH/Em7YTpx1NRKiYRtR4GzajbEFrJ7Ya+EMhqCGuyBBCh72xNSnXiJT9G
         ZcQUk/7fu6s7MACEpg69/jsZC99DGkNHe+z/wuj8KqW3pJVDbzhjH0GZzwJ+Q/QerSnG
         2J+LbCydyL4zS556/qgQj4dM/W0Y9IaIQUEEHQIBq0+iDKL5rKrUmIhfqxOEXleoR+cZ
         X5EVYS21qypUlIH9nCUgQcvFJSZRbDwJchYu4WCQJhC6xdSroCTGB/for/+bD5pNpNJg
         xZpaqHAVVUmkNeVx4f1BSmCc68k/OoLAn6LEpukHF26FjKOXz57pQQP6VyXZKlk0DXpg
         xg9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573378; x=1799178178;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k3bOsYPdKci1t+n0bsmD0I/H7T2UOPmmouHd7Kfq3m0=;
        b=IqJriOPM8EhrsgaZvMUyAPREv+FEweiniA2jJZkOLfa2sh9IYdhFK99TmUjEFSSq1v
         NuSIe/fe4p0nC/3NUqTpvuvuWtm2V12X0u/EQQL9l71VMHtUJzltdvdCwB07sAlIdguu
         YOTSMmdTJgH3qm4z1XYP+h5WndRTt0i/+ZtGkRCZGoMIprw+6hyHNPyW83Pf69NohvuJ
         6B/a18kH/azE/kJ0Is2i0nykFAz+QBvjsWDBIPeKjzDXoegC8uN99mALBl/GFsTS7JV7
         cr65BdhhVfInzVCVfqZ+XetWXRAuPdg12lEsN7gVqIRYJXR+uxg4D9oiYVxzvf5gbEgj
         WNog==
X-Forwarded-Encrypted: i=1; AL+hErFcDSDWNFDn21HHetI2Xk1GEnG466irUwd4JAB5gBvRU/J3PonGIBaOJkkuscaPw+ercp+DX+Ureko3Rx7b23ha@lists.infradead.org
X-Gm-Message-State: AB4q+uGtooLY4z0640NuHuq8alC6mLstal3AIiy3RJvmN54mjVXcHqHH
	zOadBD1pyejFyKOGtqgxowx5c5Zk8bgoMIxnukJ/R8zB7RD5y9M7qzwG
X-Gm-Gg: AZFdTZfSH+jcQl6We4QTXIAvtpyKCkkNl7d6a4nkyQ0LK/h+s/KVavwx+VRDTAXzkEd
	i49ASJlcztvZ7Kg9o+kfDX8a+/RU0zLJW/uZP6Ycmb3oEaYfmoKM1k4nWtgCPNk03jTGI/EyOzv
	Zmz4rO5FWxyq5uTdkPbnUH7uI5zw27erpixwZxjVNeqgZ2BA6gk4pywIgo2Ed9d7ydcHeH5/vgh
	YBRm36NupjcuS4eXs1Y2liq/v2DrIQnXZsC+Nn2hBv6nn59CqGax475OJn8TNzEq2xmO8IOx2He
	g55UfhjOL4qmtIHVQ9rXWiZVfXpetNk3VZoJH1QwVoXqpc9/wEZzy2SheIwDjtaBpAXhdzi667l
	RLsz2BhLErMw9trhV+vnT4cnzGqDQVq62mtgPl58FHJr+/DplabPqkHBG7Ori3KGjCOxMpCNWK/
	XBnC3Fwp3D8gSxEV1FGFKv+lDLRd66DLjvWQk7oTSzdWTFsrEFdp0Ki1e+CYIaUNT+ZTdK2OB8D
	n/OifCj1hbv2ytceVRv3jGc5mDqPtHKt1DFBl0YHcP29lcJ3BAE05DASgAesUv6LVtQ1ZlyGfUj
	9NifNH1AmdoAREz4i7BjFIjf/Vp/fSM9XQQK0D3s5nH6gT61FNm/87XHWiEMTbjSBFAHFKlOERM
	34cOZslheL93F
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a92 with SMTP id 5b1f17b1804b1-4bf39370bc8mr97204605e9.9.1798573377995;
        Tue, 29 Dec 2026 11:42:57 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm70082560f8f.40.2026.12.29.11.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:42:57 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH] arm64: dts: amlogic: khadas-vim3: mark the Ethernet PHY as a wakeup source
Date: Tue, 29 Dec 2026 20:42:49 +0100
Message-ID: <20261229194249.270488-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_114300_694553_2F0E415D 
X-CRM114-Status: GOOD (  11.48  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Khadas VIM3 uses a Realtek RTL8211F Ethernet PHY whose interrupt is
routed to GPIOZ_14.  Mark the PHY as a wakeup source so it can wake the
system from suspend-to-idle on a Wake-on-LAN magic packet, matching other
Amlogic boards (e.g. Odroid-N2, Odroid-HC4).

Deep suspend (mem) still hangs on resume on this board.  That is a
separate VIM3 issue, also present with the vendor 6.18.44 kernel, so WoL
was validated with s2idle (freeze).

Tested on a Khadas VIM3 (G12B): with the PHY interrupt registered as a
wakeup source the board resumes from s2idle on a magic packet (uptime
continues and SSH comes back); without it the packet does not wake the
board.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi b/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
index 73aa6b5a5de7..86c2a2e88ced 100644
--- a/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
@@ -298,6 +298,7 @@ external_phy: ethernet-phy@0 {
 		interrupt-parent = <&gpio_intc>;
 		/* MAC_INTR on GPIOZ_14 */
 		interrupts = <26 IRQ_TYPE_LEVEL_LOW>;
+		wakeup-source;
 	};
 };
 
-- 
2.47.3


