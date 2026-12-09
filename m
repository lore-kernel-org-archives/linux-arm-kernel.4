Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253DD606A6A4
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E66+3laR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUuAemFc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yrLlzHI+ASVP17CLl6W3Pwr1k6EsX4DXMZTBYCXeLMc=; b=E66+3laRq5JG1dQr+xuStAvQE1
	UDydQRdk/97f/D9imvAJLLt14XzXep+LeDWDKDPu2+u93Z3Yku0Y9+GciZH8hCPmGDdKvIzOJwxqY
	ks8A5nTZuw9lPSgHqJ3ytHxVdsWuXDa/wgdfNlZyRdPiT/cJ8l84DmtPHQ9c+HZGTGLY78bol2+eQ
	ZQIyefP6osyAm8h/jFn5zr4i41zAVoBvuemb/+9XyaQ7Z68cMICTINskLqDOKX0l6+8FvycKzOh07
	RNIFlXa2PseLZMcBC1b+awlBF9LK8nRWNj0cpdFKqc2E7DsPvfydYbqahBHdoLt46aR3xOfrhV2YN
	hAw/e32w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbH7H-0000000C2qf-0ieQ;
	Wed, 09 Dec 2026 12:49:51 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbH7E-0000000C2q5-3rZy
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:49:50 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so472803a91.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 04:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796820588; x=1797425388; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yrLlzHI+ASVP17CLl6W3Pwr1k6EsX4DXMZTBYCXeLMc=;
        b=uUuAemFcO6VYmOFTJxihTKF5S3X/HYEblhsinXbt7AXhEOibeHfbV/tGTmYfA/H1GO
         awXyyxFkFiLKccUHlVKQlD7yNlInHRSiqgnzswl9l9ZUd86/Adx7XSV+aJRtZ9scJpLH
         l1jo6ePjo/HY7G9pAdE91jdfjPA/UqOXQehnKVdQ54Dg+I7nqvVO8IamcbqRnbaLyIsM
         /FfK3ltyNMytb1mlxFEk6RWwtR/Gz/4KPOMg5fzpA0odCippDe/pMfeDYWgVNOWRRxC2
         NgnI7kwwaMSN/3/x3A0wE9b+Qo5l05iT5+lb+vWytdgjDK9rY9W9U/k1+Uab/tWcohMc
         ocbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820588; x=1797425388;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yrLlzHI+ASVP17CLl6W3Pwr1k6EsX4DXMZTBYCXeLMc=;
        b=Vo0sypKma2tpQQB9JVKZCd2StIwzF7KQuFzg9cdx3g6DBIQZArhkINOvxL7P1Kx44P
         niiO81tvsSqgsy+2xs5ReU84jZ4D3NEZxZfkke/PO41PANO7dywDoqerVT/Bpizocx+u
         RDDc4fziirD5Q/lgRlH8P4ls2gLe24AvWoD7vBxEnjZvubulXw4nmvDhWnwcYUpNMYTq
         Xx2kbF6Kh8kpoxMlJh/XBUC+uqo2C0+HUWvKkYOJGdvXGcE1QicWmVVkTlOcV0oL7omG
         Go7cGHJxq534s0WQp0bQ6slAv2usyR8wefUMZWrF88/8epueRPNG+RcdGVDRfkWOV49W
         Ckrg==
X-Forwarded-Encrypted: i=1; AL+hErERCyfRThpquy10+Ay5ptEi2AjKTXVW5JS+JMTVOSEr6olT7PlN2ejc+dMvov8+RyXHbti6wZI27kcWvZ726MKk@lists.infradead.org
X-Gm-Message-State: AB4q+uEUf+CMe6iL9VpkuEqo9fCvWcyIxnPnWYPcYVQBoncF6LFo8uDh
	F9E50D5kQuhVKrL4U9rv/yz8yyVmfSImpwH97ekvitUZPmwzyXJRMOCu
X-Gm-Gg: AZFdTZchSWeKvyMU+AnttsxQJL64J+3okCrZMenmdiEY960J96aeWc+uWctKcQ3Ljnt
	j8VlQH08bRYV9Q21T4l1szvoStCyHkb5QhOELkzHMNThYJMS2rzWb8FljxjpN3VKE5FmUcJ0HIl
	Syfom8TINxAhDH8O+pN4XrXkjj2okkjiPHJuKpjKTGtTzs0HH6QhFSze088MPqFnFXNx9fNn0nS
	bVaCng6iSPuX2KxTiHSi5EwEt+byZ3QHXSbZjaYcPQxHiU5uoWfkkNpIdddjdYzRi5clDJ1EDhq
	K2VoLP1AM5vIUvmJ/0BHxy4UX2giVbRGkyutqIxP5PMt6GkI6igIuGIjM2z/CUeVFQrSvXA7seP
	VTlQlhZUR2XPR7Yh1Lz8u1EhPp/EMMCdp2QYk2fnS8rZmRbzNxEVcGGiPy9+YuZhxikPJv4yBPw
	J3Aoozy33RTcHL/OyPvD1lNqdxi/hpqbi7serrh2e0vSdqAqcEBEvfB11Y4kM9SElkt2AOj4tKh
	Kag0VV/fVMXySDosZCS59K3ljvWzaAxP+pe9/BeoUUnTZYKjp+PAoSCwkgfuFlJvAakdrACMq7e
	TTBipfFGnL/GMdxcumtNQ3tKr6AtYwK5+g==
X-Received: by 2002:a17:90b:57eb:b0:3b4:f23:43f8 with SMTP id 98e67ed59e1d1-3b86f39b84bmr2961160a91.20.1796820587854;
        Wed, 09 Dec 2026 04:49:47 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87314b0adsm1380954a91.2.2026.12.09.04.49.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:49:47 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: james.morse@arm.com,
	ben.horgan@arm.com
Cc: reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v2] arm_mpam: make the mon_sel_lock guard return -EIO
Date: Wed,  9 Dec 2026 20:49:43 +0800
Message-Id: <20261209124943.2539948-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_044948_961193_BE67229B 
X-CRM114-Status: GOOD (  12.47  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The mon_sel_lock guard class reports -EBUSY when the lock cannot be taken,
but every other failure path of mpam_mon_sel_lock() returns -EIO.

Encode the error with ERR_PTR(-EIO) in the guard class, so that
ACQUIRE_ERR() reports -EIO as well. The cleanup must not unlock an error
pointer, so it now uses IS_ERR_OR_NULL().

Suggested-by: Ben Horgan <ben.horgan@arm.com>
Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---

Changes in v2:
- Use !IS_ERR_OR_NULL() in the cleanup condition (suggested by Reinette
  Chatre).
- Drop the Fixes tag and the resctrl user-visible effect from the commit
  message: the ACQUIRE() sites do not return to resctrl, so this is an
  internal consistency change.
 drivers/resctrl/mpam_internal.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 1f86cc158100..b31a5b26e483 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -204,8 +204,8 @@ static inline int mpam_mon_sel_lock_init(struct device *dev,
 }
 
 DEFINE_CLASS(mon_sel_lock, struct mpam_msc *,
-	     if (_T) mpam_mon_sel_unlock(_T),
-	     mpam_mon_sel_lock(msc) ? msc : NULL, struct mpam_msc *msc);
+	     if (!IS_ERR_OR_NULL(_T)) mpam_mon_sel_unlock(_T),
+	     mpam_mon_sel_lock(msc) ? msc : ERR_PTR(-EIO), struct mpam_msc *msc);
 DEFINE_CLASS_IS_COND_GUARD(mon_sel_lock);
 
 /* Bits for mpam features bitmaps */

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.34.1


