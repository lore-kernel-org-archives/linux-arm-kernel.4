Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4CAD60DBD44
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 17:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cpw+kJaE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=d7LTD2zzCX//HJF6ZwwkrYDl9u8yPNCFY3bTxnq2B2w=; b=Cpw+kJaEXfVotB
	ruFWdp23L+mr6r4IH8gdbUx3NAWnPqEZyWTu7VR+JOtooaWPWGN3uQisQOwQdW73NDYI/pmW2Tg5u
	8DiFcn/bmMaiJwpoqVLowgHKFJUZUBZqjQqdlDYBDHSM26M67pQpYGe1ttvHJF77gtxwQSOLpyaMk
	QhOlnUEo7mnggSSz1Xw14mWur9Zjj05f6QGqziL+ulNd5OIGB+zZ0A8xUK3Svj4BugtRQKywrqpHb
	yedW4xqCUItrwz37A2zDKWHPFxKQIq5xRL8ScU2qlKkxFWG13Z+D/2I8l6iX+vGrM2N+6P9661Sdp
	FSAGv4PjxPPhh20IPUjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWt-00000008qjY-1pGP;
	Mon, 21 Dec 2026 17:50:35 +0000
Received: from mail-wr1-f53.google.com ([209.85.221.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWP-00000008qJC-1bs5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 17:50:08 +0000
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1298177f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 09:50:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875403; x=1798480203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d7LTD2zzCX//HJF6ZwwkrYDl9u8yPNCFY3bTxnq2B2w=;
        b=B0+X5JxX8K4nGoX861OrDUwfcPZfiteLp5fYVreUzL0kemQj//JbArzTjjqKaQnKhW
         pacvxm0AXqAr4vQ9ssWoQWloVTszMuO4Oqw8oytN/Q7ptsrlGLYXgHM7USyF61t8u2wR
         OxNzCnWXAej9phwRk3rGHRS8A3k4coMREgcn2XbE9HNozsvw7xCrFDkSmCXZ9s6a4MFW
         VpRcXQ0xWAdUv9hgIAc7dKS2yzY87SPCceqiu4ccZ0WFnUwFXNyy3vd9GhaUsZo3aHJR
         kMKuJdNgZiNTkaGH/9q2YYZg6wOydqzuYP5zwFcNsqRekSgEl2tI/n64vcC0YNyCNlnN
         RCUg==
X-Forwarded-Encrypted: i=1; AL+hErHq+REy9wmM8VhjXQbN5Yz5V1ZJHov8ch+3EBZUjwBGPAAoPVArUwGAigVVCxsX36SdsynjMNUN1iYZ5gGxJ2xU@lists.infradead.org
X-Gm-Message-State: AB4q+uGS5kJtFxrbWYq/TaQLve3GmdCC0KsrjOHYvhkIAsBCKpDbwplu
	dYuVRbmaAJBXz5qTnd7WAVF9AqyvhY6T9btBRFPa/oGvmHeDXetz+3UA
X-Gm-Gg: AZFdTZfBHHRyJxXjrwT8iCjRKNKoyZ8T8wa7cnqNMRlrRW6AtBbP/NsfBCpjk7WWRnW
	03Zrf4Umd4RSRukluYphdtebF2vEK6/x1Ji8htLVuV2QeV4z6ft7D8oDsb8jnN2PxJgX6y9Sast
	ZmcT4ncCD3HFEn16uafrPrnYZehUxMfEZgCvy3Ym4QnSk/GRd01g4T0A34NfOYwhVWOHENLUpTN
	mWwkkE5Z3j2XBjRiesoNl2J57MYGu3ffJp+pMbm7c5QXsmi2hOK1QQP/E4sAD4OKBZnWf4AjPEx
	HuzQVOZEZEyEYmEfLdyfcL3cdAZ2Cl4oJ+NPxYuOD4htncGNr8XJygRGVUQYAmCQlD52TklFrOn
	fogwKNYpeYSg5s44fYXeDtk0oQcbcv6QXElU8LQ+4KWk2YB4rwG/LykL9cjKvfbvWoB4CiDFV46
	ml32XAqaacBLLFeZQXlo5ZxJ0h6JGu+oRExnXS5CijwEmRhqMTLtCWgVuYHhEYliMlPNVCThZq/
	sz9p+ox2K94SEmmGnhGr9wlMAJPk2kmUlT6vmG6QkBivder2fZ6LpZVIUu+KDmu/cZfOOxVMc5U
	SsQcu53t4C+lXz2yilKFKobfTNk6ePJFkjuV45o3P1b5pNWoa1E/H84gTitJAgfKjZLEzDqZ6/5
	ao8NrmTaJSnAMsxTzfluosE0ccyspnqO6FZzEb63WnqkZrw==
X-Received: by 2002:adf:e186:0:b0:4e8:c223:fad5 with SMTP id ffacd0b85a97d-4eee36c834cmr13461703f8f.22.1797875403544;
        Mon, 21 Dec 2026 09:50:03 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm13643536f8f.58.2026.12.21.09.50.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:50:03 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	Chuan Liu <chuan.liu@amlogic.com>
Subject: [PATCH v2 3/3] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Mon, 21 Dec 2026 17:49:58 +0000
Message-ID: <20261221174958.478862-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221174958.478862-1-tanure@linux.com>
References: <20261221174958.478862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_095005_450727_4A542DDE 
X-CRM114-Status: UNSURE (   9.72  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the Mali GPU and give it its supply.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..7ebd0cbac227 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -337,6 +337,11 @@ khadas_mcu: system-controller@18 {
 	};
 };
 
+&mali {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &nna_thermal {
 	trips {
 		nna_active: nna-active {
-- 
2.56.1


